From: "arnetheduck" <arnetheduck@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nimbus: init at 23.2.0
Date: Tue, 06 Dec 2022 18:56:52 +0000
Message-ID: <193216.rc1041343323@nixpkgs.nixlore.dev>
In-Reply-To: <193216.rc1040702711@nixpkgs.nixlore.dev>
References: <193216@nixpkgs.nixlore.dev> <193216.rc1040702711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193216#discussion_r1041343323
X-GitHub-Login: arnetheduck
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/nimbus/default.nix b/pkgs/applications/blockchains/nimbus/default.nix
> @@ -0,0 +1,64 @@
> [...]
> +  in [ fakeGit fakeLsbRelease which nim ];
> +
> +  enableParallelBuilding = true;
> +
> +  NIMFLAGS = lib.optionalString (!nativeBuild) " -d:disableMarchNative";
> +
> +  # WARNING: Version 1.6.10 is known to be stable.
> +  makeFlags = makeTargets ++ [ "USE_SYSTEM_NIM=1" ];

ie the build of nim would have to store this in some package metadata then the nimbus build would have to reload it - _in theory_, Nim can print it but this is quite unreliable / could be spoofed by someone malicious (ie it would be better if the build system fetched this from git as part of the build process) - it's still a better version check than relying on version number..

```
[arnetheduck@praeceps nimbus-eth2]$ ./env.sh nim -v
Nim Compiler Version 1.6.11 [Linux: amd64]
Compiled at 2022-12-01
Copyright (c) 2006-2021 by Andreas Rumpf

git hash: 7f90bcf5b4cbe5b7da534dd79bafbb4cafb313fa
active boot switches: -d:release
```
