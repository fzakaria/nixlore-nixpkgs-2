From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] texlive: use version info from tlpdb instead of hardcoding
Date: Sat, 22 Apr 2023 19:17:49 +0000
Message-ID: <206763.rc1174452710@nixpkgs.nixlore.dev>
In-Reply-To: <206763.rc1164794566@nixpkgs.nixlore.dev>
References: <206763@nixpkgs.nixlore.dev> <206763.rc1164794566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206763#discussion_r1174452710
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tex/texlive/default.nix b/pkgs/tools/typesetting/tex/texlive/default.nix
> @@ -109,39 +115,46 @@ let
> [...]
> +    urls = map (up: "${up}/tlpkg/texlive.tlpdb.xz") urlPrefixes;
>      hash = "sha256-vm7DmkH/h183pN+qt1p1wZ6peT2TcMk/ae0nCXsCoMw=";
>    };
>  
> -  tlpdb-nix = runCommand "tlpdb.nix" {
> -    inherit tlpdb;
> +  tlpdbNix = runCommand "tlpdb.nix" {
> +    inherit tlpdbxz;

Ok, I have opted for nesting under `texlive.tlpdb`, and while I was there, I exposed `tlpdbxz` ~and `version`~.
