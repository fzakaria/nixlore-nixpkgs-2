From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] texlive: fix kpathsea path expansion
Date: Thu, 09 Mar 2023 19:44:27 +0000
Message-ID: <220228.rc1131513544@nixpkgs.nixlore.dev>
In-Reply-To: <220228.patch.bab298bf031e@nixpkgs.nixlore.dev>
References: <220228@nixpkgs.nixlore.dev> <220228.patch.bab298bf031e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220228#discussion_r1131513544
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tex/texlive/bin.nix b/pkgs/tools/typesetting/tex/texlive/bin.nix
> @@ -30,6 +30,8 @@ let
>        for i in texk/kpathsea/mktex*; do
>          sed -i '/^mydir=/d' "$i"
>        done
> +
> +      sed -i '/^#define ST_NLINK_TRICK/d' texk/kpathsea/config.h

Excellent catch. I wonder how many other things were broken because of this, and we did not know.

Could you please add a short comment explaining why we need this patch? E.g. "ST_NLINK_TRICK causes kpathsea to treat folders with no real subfolders as leaves, even if they contain symlinks to other folders; must be disable to work correctly with the nix store" (actually if you think of anything clearer than that, that would be great).

Best if accompanied by a reference, say link to the manual if it's a stable link, or clear indication "see kpathsea manual section XXX" or similar.
