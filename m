From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texlive: improve reproducibility
Date: Tue, 26 Apr 2022 13:24:28 +0000
Message-ID: <169080.rc858709849@nixpkgs.nixlore.dev>
In-Reply-To: <169080.rc858703549@nixpkgs.nixlore.dev>
References: <169080@nixpkgs.nixlore.dev> <169080.rc858703549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169080#discussion_r858709849
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tex/texlive/combine.nix b/pkgs/tools/typesetting/tex/texlive/combine.nix
> @@ -225,14 +225,17 @@ in (buildEnv {
>  
>      perl `type -P mktexlsr.pl` --sort ./share/texmf
>      ${bin.texlinks}/bin/texlinks "$out/bin" && wrapBin
> -    perl `type -P fmtutil.pl` --sys --all | grep '^fmtutil' # too verbose
> +    FORCE_SOURCE_DATE=1 perl `type -P fmtutil.pl` --sys --all | grep '^fmtutil' # too verbose

the page you link states that FORCE_SOURCE_DATE is non-standard
