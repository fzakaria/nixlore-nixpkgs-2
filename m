From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] stdenv: Nix-driven bootstrap of gcc
Date: Wed, 01 Feb 2023 22:39:23 +0000
Message-ID: <209870.rc1093807456@nixpkgs.nixlore.dev>
In-Reply-To: <209870.r1279925010@nixpkgs.nixlore.dev>
References: <209870@nixpkgs.nixlore.dev> <209870.r1279925010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209870#discussion_r1093807456
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gcc/common/external-bootstrap.nix b/pkgs/development/compilers/gcc/common/external-bootstrap.nix
> @@ -0,0 +1,166 @@
> [...]
> +      postPostInstallPhase = lib.optionalString langJit ''
> +        # this is to keep clang happy
> +        mv $out/lib/gcc/${stdenv.targetPlatform.config}/${version}/* $out/lib/gcc/
> +        rmdir $out/lib/gcc/${stdenv.targetPlatform.config}/${version}
> +        rmdir $out/lib/gcc/${stdenv.targetPlatform.config}
> +      '' + lib.optionalString enableLibGccOutput ''
> +        # eliminate false lib->out references
> +        find $lib/lib/ -name \*.so\* -exec patchelf --shrink-rpath {} \; || true

Isn't `--shrink-rpath` plagued by the same https://github.com/NixOS/patchelf/issues/453 issue where actual strings might not be wiped out? `nuke-references` sound more direct way to achieve reference removal.

I'm also not sure it's a false reference. Which libraries (apart from `libgcc_s.so`) you intend to change here and what paths you are removing?
