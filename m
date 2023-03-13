From: "chvp" <chvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zsh: set environment variables in zshenv instead of zprofile
Date: Mon, 13 Mar 2023 09:18:24 +0000
Message-ID: <217205.rc1133637323@nixpkgs.nixlore.dev>
In-Reply-To: <217205.patch.8e2e741ab5bd@nixpkgs.nixlore.dev>
References: <217205@nixpkgs.nixlore.dev> <217205.patch.8e2e741ab5bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217205#discussion_r1133637323
X-GitHub-Login: chvp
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

Should this not be wrapped in an `if` to check whether this has already happened? Opening a login shell as a subshell now overwrites e.g. EDITOR again, because home-manager has a check like it but this doesn't.
