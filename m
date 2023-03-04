From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zsh: set environment variables in zshenv instead of zprofile
Date: Sat, 04 Mar 2023 08:59:45 +0000
Message-ID: <217205.rc1125422897@nixpkgs.nixlore.dev>
In-Reply-To: <217205.rc1121369702@nixpkgs.nixlore.dev>
References: <217205@nixpkgs.nixlore.dev> <217205.rc1121369702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217205#discussion_r1125422897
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

Also, please note that `$out/etc/zprofile` generates `/nix/store/hash-zsh-version/etc/zprofile` and `environment.etc.zprofile` generates `/etc/zprofile`.  They are different files.
