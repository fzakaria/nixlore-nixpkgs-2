From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] texlive.combine: split static $TEXMFDIST into a separate derivation
Date: Sun, 29 Jan 2023 23:54:53 +0000
Message-ID: <119362.rc1090081332@nixpkgs.nixlore.dev>
In-Reply-To: <119362.rc1090060081@nixpkgs.nixlore.dev>
References: <119362@nixpkgs.nixlore.dev> <119362.rc1090060081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119362#discussion_r1090081332
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tex/texlive/combine.nix b/pkgs/tools/typesetting/tex/texlive/combine.nix
> @@ -262,16 +281,6 @@ in (buildEnv {
> [...]
> -    # I would just create links from "$out"/share/{man,info},
> -    #   but buildenv has problems with merging symlinks with directories;
> -    #   note: it's possible we might need deepen the work-around to man/*.
> -  ''
> -    for d in {man,info}; do
> -      [[ -e "$out/share/texmf/doc/$d" ]] || continue;
> -      mkdir -p "$out/share/$d"
> -      ln -s -t "$out/share/$d" "$out/share/texmf/doc/$d"/*

This happens in `texmf` already. I wouldn't do that here, precisely because it would interfere with the man pages in `bin.out`.
