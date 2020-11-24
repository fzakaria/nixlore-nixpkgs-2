From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texlive: Use lib.unique for uniqueness checks
Date: Tue, 24 Nov 2020 14:40:46 +0000
Message-ID: <104773.rc529595485@nixpkgs.nixlore.dev>
In-Reply-To: <104773.rc529594838@nixpkgs.nixlore.dev>
References: <104773@nixpkgs.nixlore.dev> <104773.rc529594838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104773#discussion_r529595485
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tex/texlive/combine.nix b/pkgs/tools/typesetting/tex/texlive/combine.nix
> @@ -31,13 +31,13 @@ let
> [...]
> -    let un_adj = l: if length l < 2 then l
> -      else optional (head l != elemAt l 1) (head l) ++ un_adj (tail l);
> -    in un_adj (lib.sort comparator list);
> +  # # TODO: replace by buitin once it exists
> +  # fastUnique = comparator: list: with lib;
> +  #   let un_adj = l: if length l < 2 then l
> +  #     else optional (head l != elemAt l 1) (head l) ++ un_adj (tail l);
> +  #   in un_adj (lib.sort comparator list);

I meant to remove it :)
