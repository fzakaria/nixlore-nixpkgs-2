From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] eukleides: specify texlive dependencies instead of buildInputs
Date: Mon, 21 Jun 2021 09:57:01 +0000
Message-ID: <123242.rc655239403@nixpkgs.nixlore.dev>
In-Reply-To: <123242.rc654976719@nixpkgs.nixlore.dev>
References: <123242@nixpkgs.nixlore.dev> <123242.rc654976719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123242#discussion_r655239403
X-GitHub-Login: SuperSandro2000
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

No, I just shortened it a bit.
