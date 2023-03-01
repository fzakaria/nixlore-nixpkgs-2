From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zsh: set environment variables in zshenv instead of zprofile
Date: Wed, 01 Mar 2023 08:57:58 +0000
Message-ID: <217205.rc1121369702@nixpkgs.nixlore.dev>
In-Reply-To: <217205.patch.8e2e741ab5bd@nixpkgs.nixlore.dev>
References: <217205@nixpkgs.nixlore.dev> <217205.patch.8e2e741ab5bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217205#discussion_r1121369702
X-GitHub-Login: Mic92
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

We would also need to move `/etc/zprofile` in the zsh module to `/etc/zshenv` and deprecate its use there in case people have added to `environment.etc.zprofile.text` i.e. by doing a warning. This file currently also sources `/etc/zprofile.local` which would need to deprecate with a warning as well.
