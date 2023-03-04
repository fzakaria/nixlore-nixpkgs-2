From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zsh: set environment variables in zshenv instead of zprofile
Date: Sat, 04 Mar 2023 08:52:53 +0000
Message-ID: <217205.rc1125422126@nixpkgs.nixlore.dev>
In-Reply-To: <217205.rc1121369702@nixpkgs.nixlore.dev>
References: <217205@nixpkgs.nixlore.dev> <217205.rc1121369702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217205#discussion_r1125422126
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/zsh/default.nix b/pkgs/shells/zsh/default.nix
> @@ -42,7 +42,7 @@ stdenv.mkDerivation {
>      "--enable-multibyte"
>      "--with-tcsetpgrp"
>      "--enable-pcre"
> -    "--enable-zprofile=${placeholder "out"}/etc/zprofile"
> +    "--enable-zshenv=${placeholder "out"}/etc/zshenv"

@testplayername  I do not think you understand the init files **nixpkgs's zsh** reads correctly.

Without this patch, zsh reads:

1. `/etc/zshenv`
2. .zshenv of users'
3. `/nix/store/hash-zsh-version/etc/zprofile` (ignore that it will be compiled to zprofile.zwc).  In `/nix/store/hash-zsh-version/etc/zprofile`, zsh reads `/etc/zprofile` if that exists and otherwise `/etc/profile` on nixos; on non-nixos, zsh reads `/etc/zprofile`.
4. some more init files

With this patch, zsh reads:

1. `/nix/store/hash-zsh-version/etc/zshenv` (ignore that it will be compiled to zshenv.zwc).  In `/nix/store/hash-zsh-version/etc/zshenv`, zsh reads `/etc/zshenv` if that exists and otherwise `/etc/profile` on nixos; on non-nixos, zsh reads `/etc/zshenv`.
2. .zshenv of users'
3. `/etc/zprofile`
4. some more init files
