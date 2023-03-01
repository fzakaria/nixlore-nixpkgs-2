From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zsh: set environment variables in zshenv instead of zprofile
Date: Wed, 01 Mar 2023 09:37:59 +0000
Message-ID: <217205.rc1121415295@nixpkgs.nixlore.dev>
In-Reply-To: <217205.rc1121369702@nixpkgs.nixlore.dev>
References: <217205@nixpkgs.nixlore.dev> <217205.rc1121369702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217205#discussion_r1121415295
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

> We would also need to move /etc/zprofile in the zsh module to /etc/zshenv and deprecate its use there in case people have added to environment.etc.zprofile.text i.e. by doing a warning.

I do not understand what you suggest doing and the reason behind it.  Could you elaborate them?

> This file currently also sources /etc/zprofile.local which would need to deprecate with a warning as well.

Why does that file need to be deperated?
