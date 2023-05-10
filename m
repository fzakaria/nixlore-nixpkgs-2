From: "eliasnaur" <eliasnaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] darwin.stdenv: Update to LLVM 15 and clang to 15.0.7
Date: Wed, 10 May 2023 17:17:27 +0000
Message-ID: <229786.rc1190200642@nixpkgs.nixlore.dev>
In-Reply-To: <229786.patch.7a4c78dc4e46@nixpkgs.nixlore.dev>
References: <229786@nixpkgs.nixlore.dev> <229786.patch.7a4c78dc4e46@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229786#discussion_r1190200642
X-GitHub-Login: eliasnaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/darwin/default.nix b/pkgs/stdenv/darwin/default.nix
> @@ -314,403 +308,604 @@ rec {
> [...]
>  
> -      initialPath = import ../generic/common-path.nix { inherit pkgs; };
> -      shell = "${pkgs.bash}/bin/bash";
> +      preHook = commonPreHook + ''
> +          export PATH_LOCALE=${prevStage.darwin.locale}/share/locale
> +        ''
> +        # Having this set when trying to cross-compile to Linux causes problems, so only set it
> +        # when building for Darwin.

Nit: consider dropping this comment. It seems clear that darwin specific stuff should be guarded by platform checks, by principle.
