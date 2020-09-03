From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netpbm: Fix cross platform build
Date: Thu, 03 Sep 2020 20:44:06 +0000
Message-ID: <97009.rc483243622@nixpkgs.nixlore.dev>
In-Reply-To: <97009.patch.47b128ce8da1@nixpkgs.nixlore.dev>
References: <97009@nixpkgs.nixlore.dev> <97009.patch.47b128ce8da1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97009#discussion_r483243622
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/netpbm/default.nix b/pkgs/tools/graphics/netpbm/default.nix
> @@ -27,16 +28,43 @@ stdenv.mkDerivation {
> [...]
> +
> +      substituteInPlace buildtools/install.sh \
> +          --replace 'STRIPPROG-strip' 'STRIPPROG:-${stdenv.lib.getBin stdenv.cc.bintools.bintools}/bin/${stdenv.cc.targetPrefix}strip'
> +    '');
> +
> +  preBuild = ''
> +    pushd buildtools
> +    make CC=${buildPackages.stdenv.cc}/bin/${buildPackages.stdenv.cc.targetPrefix}cc

Could you clarify why is this needed? Would not the default `CC = cc` in `config.mk` already be  the same?

```
nix-repl> pkgsCross.aarch64-multiplatform.buildPackages.stdenv.cc.targetPrefix       
""
```
