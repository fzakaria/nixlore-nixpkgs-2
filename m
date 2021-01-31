From: "bobrik" <bobrik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/71] Native support for Apple Silicon
Date: Sun, 31 Jan 2021 05:29:38 +0000
Message-ID: <105026.c770329913@nixpkgs.nixlore.dev>
In-Reply-To: <105026@nixpkgs.nixlore.dev>
References: <105026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105026#issuecomment-770329913
X-GitHub-Login: bobrik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ugh, something is weird with python3 after my commits.

Before:
```
ivan@work: ~/projects/nixpkgs on ivan/apple-silicon
$ /nix/store/25v1bdij6y4a1k7fym3nmljcc2qv9g9v-python3-3.8.7/bin/python3 -c 'import platform; print(platform.mac_ver())'
('11.1', ('', '', ''), 'arm64')
```
After:
```
ivan@work: ~/projects/nixpkgs on ivan/apple-silicon
$ /nix/store/j29njy7hia6f91l0zz0id38p1gf01vjn-python3-3.8.7/bin/python -c 'import platform; print(platform.mac_ver())'
('10.16', ('', '', ''), 'arm64')
```
The code is reading `/System/Library/CoreServices/SystemVersion.plist` and I can see that somehow new python sees different contents.

Before:
```
$ /nix/store/25v1bdij6y4a1k7fym3nmljcc2qv9g9v-python3-3.8.7/bin/python3 -c 'f = open("/System/Library/CoreServices/SystemVersion.plist", "r"); print(f.read())'
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0">
<dict>
	<key>ProductBuildVersion</key>
	<string>20C69</string>
	<key>ProductCopyright</key>
	<string>1983-2020 Apple Inc.</string>
	<key>ProductName</key>
	<string>macOS</string>
	<key>ProductUserVisibleVersion</key>
	<string>11.1</string>
	<key>ProductVersion</key>
	<string>11.1</string>
	<key>iOSSupportVersion</key>
	<string>14.3</string>
</dict>
</plist>
```
After:
```
$ /nix/store/j29njy7hia6f91l0zz0id38p1gf01vjn-python3-3.8.7/bin/python -c 'f = open("/System/Library/CoreServices/SystemVersion.plist", "r"); print(f.read())'
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0">
<dict>
	<key>ProductBuildVersion</key>
	<string>20C69</string>
	<key>ProductCopyright</key>
	<string>1983-2020 Apple Inc.</string>
	<key>ProductName</key>
	<string>Mac OS X</string>
	<key>ProductUserVisibleVersion</key>
	<string>10.16</string>
	<key>ProductVersion</key>
	<string>10.16</string>
	<key>iOSSupportVersion</key>
	<string>14.3</string>
</dict>
</plist>
```
This in turn results in the following from `lib/python3.8/site-packages/wheel/bdist_wheel.py`:
```
AssertionError: would build wheel with unsupported tag ('cp38', 'cp38', 'macosx_10_16_arm64')
```
The list of supported platforms starts with `macosx_11_0`.
