From: "apfelkuchen6" <apfelkuchen6@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] texlive: multi-output packages (subset of #250805)
Date: Wed, 23 Aug 2023 21:07:44 +0000
Message-ID: <250963.rc1303543339@nixpkgs.nixlore.dev>
In-Reply-To: <250963.patch.333a351b288a@nixpkgs.nixlore.dev>
References: <250963@nixpkgs.nixlore.dev> <250963.patch.333a351b288a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250963#discussion_r1303543339
X-GitHub-Login: apfelkuchen6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tex/texlive/generate-fixed-hashes.nix b/pkgs/tools/typesetting/tex/texlive/generate-fixed-hashes.nix
> @@ -5,7 +5,7 @@ with lib; let
>  
>    # ugly hack to extract combine from collection-latexextra, since it is masked by texlive.combine
>    combine = lib.findFirst (p: (lib.head p.pkgs).pname == "combine") { pkgs = [ ]; } (lib.head texlive.collection-latexextra.pkgs).tlDeps;
> -  all = filter (p: p ? pkgs) (attrValues (removeAttrs texlive [ "bin" "combine" "combined" "tlpdb" ])) ++ [ combine ];
> +  all = filter (p: p ? pkgs) (attrValues (removeAttrs texlive [ "bin" "combine" "combined" "tlpdb" ])) ++ [ { inherit (combine) pkgs; } ];

Might as well get rid of that abomination now and use the internal interface `__pkgs`, this makes my eyes bleed.
