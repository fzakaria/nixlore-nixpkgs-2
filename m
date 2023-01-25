From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kubo-migrator: add migration from 12 to 13
Date: Wed, 25 Jan 2023 17:37:42 +0000
Message-ID: <209304.rc1086952450@nixpkgs.nixlore.dev>
In-Reply-To: <209304.rc1086548630@nixpkgs.nixlore.dev>
References: <209304@nixpkgs.nixlore.dev> <209304.rc1086548630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209304#discussion_r1086952450
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/kubo-migrator/all-migrations.nix b/pkgs/applications/networking/kubo-migrator/all-migrations.nix
> @@ -23,8 +23,9 @@ let
>    };

> Please try it yourself.

good idea ^^

> go: inconsistent vendoring in /build/source/fs-repo-12-to-13

https://discourse.nixos.org/t/buildgomodule-with-local-src-inconsistent-vendoring/8641

> It looks like this is how a bad vendorSha256 manifests itself

https://discourse.nixos.org/t/inconsistent-vendoring-in-buildgomodule-when-overriding-source/9225/2

> overrideAttrs and buildGoModule aren’t aware of each other

https://github.com/NixOS/nixpkgs/issues/86349

&rarr; override buildGoModule
https://github.com/milahu/nixpkgs/tree/Luflosi/update/kubo-migrator
(please ignore pkgs/build-support/go/module2.nix)

the problem is that overrideAttrs does not work, so `vendorHash != null`, so its using the wrong vendor folder

configurePhase:

```sh
runHook preConfigure

export GOCACHE=$TMPDIR/go-cache
export GOPATH="$TMPDIR/go"
export GOPROXY=off
export GOSUMDB=off
cd "$modRoot"
rm -rf vendor
cp -r --reflink=auto /nix/store/nd7scmc52v6bm2qvh7vwdqcd74a9bjzw-kubo-migrator-2.0.2-go-modules vendor


runHook postConfigure
```

see also
pkgs/build-support/go/module.nix
