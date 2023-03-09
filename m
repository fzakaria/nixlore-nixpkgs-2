From: "apfelkuchen6" <apfelkuchen6@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] texlive: fix kpathsea path expansion
Date: Thu, 09 Mar 2023 22:22:53 +0000
Message-ID: <220228.rc1131682638@nixpkgs.nixlore.dev>
In-Reply-To: <220228.rc1131513544@nixpkgs.nixlore.dev>
References: <220228@nixpkgs.nixlore.dev> <220228.rc1131513544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220228#discussion_r1131682638
X-GitHub-Login: apfelkuchen6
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

Added a comment.

One of the main purposes of the luaotfload font database is that it allows finding fonts by font name, which generaly does not match the file name. So ls-R is not really a good match here.

If I understand correctly, “normal” kpathsea path searching isn't affected by this trick. The subdirectory expansion is only performed when kpathsea does filesystem (i.e. not ls-R-database) searches. This doesn't really happen since all the path components containing references to the nix store in texmf.cnf are prefixed with `!!`,  disabling filesystem searching.
