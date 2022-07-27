From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Detecting Malicious Unicode in Source Code and Pull Requests
Date: Wed, 27 Jul 2022 15:31:48 +0000
Message-ID: <182890.c1196914947@nixpkgs.nixlore.dev>
In-Reply-To: <182890@nixpkgs.nixlore.dev>
References: <182890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/182890#issuecomment-1196914947
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Running [find_unicode_control2.py](https://access.redhat.com/sites/default/files/find_unicode_control2--2021-11-01-1136.zip) from [RHSB-2021-007](https://access.redhat.com/security/vulnerabilities/RHSB-2021-007) on a checkout of 4a1f5a1a7da8bcf205f4f691408f8cc0bd906fee found a couple of control characters that seem harmless.

```
./pkgs/build-support/dotnet/dotnetenv/Wrapper/Wrapper/Properties/AssemblyInfo.cs: unicode control characters: {'\ufeff'}
./pkgs/build-support/dotnet/dotnetenv/Wrapper/Wrapper/Wrapper.csproj.in: unicode control characters: {'\ufeff'}
./pkgs/build-support/dotnet/dotnetenv/Wrapper/Wrapper.sln: unicode control characters: {'\ufeff'}
./pkgs/tools/graphics/diagrams-builder/default.nix: unicode control characters: {'\xad'}
./pkgs/development/libraries/libcaca/default.nix: unicode control characters: {'\u200b'}
./pkgs/desktops/gnome/extensions/extensions.json: unicode control characters: {'\u200c'}
```

I think it would be hard to exploit this in nixpkgs since PRs and diffs are reviewed on GitHub, that warns the reviewer: https://github.blog/changelog/2021-10-31-warning-about-bidirectional-unicode-text/
