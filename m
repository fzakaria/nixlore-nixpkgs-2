From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] eukleides: specify texlive dependencies instead of buildInputs
Date: Sun, 20 Jun 2021 19:19:24 +0000
Message-ID: <123242.rc654977396@nixpkgs.nixlore.dev>
In-Reply-To: <123242.rc654976719@nixpkgs.nixlore.dev>
References: <123242@nixpkgs.nixlore.dev> <123242.rc654976719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123242#discussion_r654977396
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/eukleides/default.nix b/pkgs/applications/science/math/eukleides/default.nix
> @@ -34,19 +38,16 @@ lib.fix (eukleides: stdenv.mkDerivation rec {
> [...]
>    outputs = [ "out" "doc" "tex" ];
>  
>    passthru.tlType = "run";
> -  passthru.pkgs = [ eukleides.tex ];
> +  passthru.pkgs = [ eukleides.tex ] ++
> +    # packages needed by euktoeps, euktopdf and eukleides.sty
> +    (with texlive; collection-pstricks.pkgs ++ epstopdf.pkgs
> +      ++ iftex.pkgs ++ moreverb.pkgs);

Thanks! Is this coming from `nixpkgs-fmt` or something similar? Happy to use it in the future, if that's the advice.
