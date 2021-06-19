From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] texlive.combine: improve creation of language files
Date: Sat, 19 Jun 2021 22:28:43 +0000
Message-ID: <127489.rc654847256@nixpkgs.nixlore.dev>
In-Reply-To: <127489.rc654839971@nixpkgs.nixlore.dev>
References: <127489@nixpkgs.nixlore.dev> <127489.rc654839971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127489#discussion_r654847256
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tex/texlive/UPGRADING.md b/pkgs/tools/typesetting/tex/texlive/UPGRADING.md
> @@ -36,7 +36,7 @@ See https://tug.org/texlive/acquire-mirror.html for instructions.
>  
>  ```bash
>  curl -L http://mirror.ctan.org/tex-archive/systems/texlive/tlnet/tlpkg/texlive.tlpdb.xz \
> -         | xzcat | uniq -u | sed -rn -f ./tl2nix.sed > ./pkgs.nix
> +         | xzcat | uniq | sed -rn -f ./tl2nix.sed | uniq > ./pkgs.nix

The second `uniq` is for packages with multiple hyphenation patterns (you get several `hasHyphens = true;` in a row). I should clarify this in the `tl2nix.sed`. At any rate, duplicates in `pkgs.nix` have no semantic effect for nix, so this is cosmetic.

I don't know about the first `uniq`. Can I just remove it? `texlive.tlpdb` does not have duplicate lines (at least, not in its current form). Certainly `-u` seems risky to me since it would erase both original and duplicate.
