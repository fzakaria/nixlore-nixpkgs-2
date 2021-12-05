From: "anund" <anund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] autorandr: install zsh completions
Date: Sun, 05 Dec 2021 08:48:38 +0000
Message-ID: <148678.rc762530078@nixpkgs.nixlore.dev>
In-Reply-To: <148678.patch.bdda2cca74af@nixpkgs.nixlore.dev>
References: <148678@nixpkgs.nixlore.dev> <148678.patch.bdda2cca74af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148678#discussion_r762530078
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/autorandr/default.nix b/pkgs/tools/misc/autorandr/default.nix
> @@ -23,7 +26,12 @@ stdenv.mkDerivation rec {
>      runHook preInstall
>      make install TARGETS='autorandr' PREFIX=$out
>  
> -    make install TARGETS='bash_completion' DESTDIR=$out/share/bash-completion/completions

I'm not sure if this is doing what's intended. Looking at the makefile I think this works by generating a path like ~`$out/share/bash-completion/completions//autorandr`

From the makefile https://github.com/phillipberndt/autorandr/blob/1.11/Makefile#L55
```
install -D -m 644 contrib/bash_completion/autorandr ${DESTDIR}/${BASH_COMPLETIONS_DIR}/autorandr
```
