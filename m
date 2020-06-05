From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] haskellPackages.c2hsc: apply patchto find gcc
Date: Fri, 05 Jun 2020 23:06:14 +0000
Message-ID: <89488.rc436200955@nixpkgs.nixlore.dev>
In-Reply-To: <89488.rc435636655@nixpkgs.nixlore.dev>
References: <89488@nixpkgs.nixlore.dev> <89488.rc435636655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89488#discussion_r436200955
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -26,6 +26,12 @@ self: super: {
>    # successfully with recent versions of the compiler).
>    bin-package-db = null;
>  
> +  # release is taking long
> +  c2hsc = appendPatch super.c2hsc (pkgs.fetchpatch {
> +    url = "https://github.com/jwiegley/c2hsc/commit/490ecab202e0de7fc995eedf744ad3cb408b53cc.patch";
> +    sha256 = "sha256-B0OcZkVrLTBCCBJL+b4vfxSTBDfTT5lKYOie3Pe187A=";

I think that;s now fine https://github.com/NixOS/nixpkgs/pull/89308#issuecomment-638795785, but I can change it if I misunderstood.
