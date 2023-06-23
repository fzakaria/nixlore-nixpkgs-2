From: "yakimant" <yakimant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nodejs: node-gyp fails to build due to hardcoded Xcode SDK paths in patch
Date: Fri, 23 Jun 2023 13:49:36 +0000
Message-ID: <239371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/239371
X-GitHub-Login: yakimant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
After `nixpkgs` upgrade we started to have a build issue with `node-gyp` for `dtrace-provider`:
```
gcc -O2 -Wall -arch i386   -c -o usdt.o usdt.c
gcc: error: Failed to determine realpath of '/Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.15.sdk' (errno=No such file or directory)
gcc: error: sh -c '/Applications/Xcode-14.3.1.app/Contents/Developer/usr/bin/xcodebuild -sdk /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.15.sdk -find gcc 2> /dev/null' failed with exit code 16384: (null) (errno=No such file or directory)
xcode-select: Failed to locate 'gcc', requesting installation of command line developer tools.
```

Removing this patch solves the issue:
https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/web/nodejs/bypass-darwin-xcrun-node16.patch (see https://github.com/NixOS/nixpkgs/pull/193759)
Maybe it is introducing new issues though.

On my machine I have the following in `/Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/` folder:
```
MacOSX.sdk
MacOSX13.3.sdk -> MacOSX.sdk
MacOSX13.sdk -> MacOSX.sdk
```

### Steps To Reproduce
We run `yarn install` and packages/lock contain `dtrace-provider`.
But I can come back with proper reproducing steps if needed.

### Notify maintainers

@marsam, @lilyinstarlight 

### Metadata

```console
❯ nix-shell -p nix-info --run "nix-info -m"

 - system: `"aarch64-darwin"`
 - host os: `Darwin 22.5.0, macOS 13.4`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.13.4`
 - channels(status): `""`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/239371
