From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zsh: set environment variables in zshenv instead of zprofile
Date: Mon, 13 Mar 2023 09:25:47 +0000
Message-ID: <217205.rc1133645776@nixpkgs.nixlore.dev>
In-Reply-To: <217205.rc1133637323@nixpkgs.nixlore.dev>
References: <217205@nixpkgs.nixlore.dev> <217205.rc1133637323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217205#discussion_r1133645776
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/zsh/default.nix b/pkgs/shells/zsh/default.nix
> @@ -64,34 +64,34 @@ stdenv.mkDerivation {
> [...]
> -    . /etc/zprofile
> +  if test -r /etc/zshenv; then
> +    . /etc/zshenv
>    else
>      emulate bash
>      alias shopt=false
> -    . /etc/profile
> +    . /etc/set-environment

Guarded by `__NIXOS_SET_ENVIRONMENT_DONE` now.
