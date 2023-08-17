From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] [WIP] texlive: change TeX Live packages into attribute sets instead of lists
Date: Thu, 17 Aug 2023 19:59:46 +0000
Message-ID: <249803.rc1297680335@nixpkgs.nixlore.dev>
In-Reply-To: <249803.patch.4e99de955c67@nixpkgs.nixlore.dev>
References: <249803@nixpkgs.nixlore.dev> <249803.patch.4e99de955c67@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249803#discussion_r1297680335
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/sagetex/default.nix b/pkgs/misc/sagetex/default.nix
> @@ -29,10 +29,8 @@ stdenv.mkDerivation (finalAttrs: rec {
> [...]
>    '';
>  
> -  passthru = {
> -    tlType = "run";
> -    pkgs = [ finalAttrs.finalPackage ];
> -  };
> +  # for texlive.combine, insist that this is a "tex" output, even if it is "out"
> +  passthru.tlOutputName = "tex";

Uff, this is not enough yet – `texlive.combine` really wants to see the `.tex` attribute. Very annoying that `mkDerivation` errors out `outputs` does not contain `"out"` or `"dev"`, otherwise `outputs = [ "tex" ]"` would solve the problem.
