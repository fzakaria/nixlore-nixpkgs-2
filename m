From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [staging] setup.sh: Support XDG_DATA_DIRS (bash completion in nix-shell)
Date: Fri, 13 Nov 2020 00:10:23 +0000
Message-ID: <103501.rc522520432@nixpkgs.nixlore.dev>
In-Reply-To: <103501.rc522453841@nixpkgs.nixlore.dev>
References: <103501@nixpkgs.nixlore.dev> <103501.rc522453841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103501#discussion_r522520432
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
> @@ -602,9 +603,11 @@ fi
>  
>  PATH="${_PATH-}${_PATH:+${PATH:+:}}$PATH"
>  HOST_PATH="${_HOST_PATH-}${_HOST_PATH:+${HOST_PATH:+:}}$HOST_PATH"
> +XDG_DATA_DIRS="${_XDG_DATA_DIRS-}${_XDG_DATA_DIRS:+${XDG_DATA_DIRS:+:}}${XDG_DATA_DIRS-}"

It is implicitly exported when `XDG_DATA_DIRS` already exists as an environment variable (and `--pure` isn't used).

Always exporting it seems more consistent. If mixing with the `nix-shell` host environment is problematic, that can be avoided with `nix-shell --pure`.

In cross compilation without `strictDeps`, mixing will occur. Perhaps `XDG_DATA_DIRS` should follow "strictDeps" behavior regardless. That will require development shells to put tools in `nativeBuildInputs` instead of `buildInputs` for bash completion to work. `nix-shell -p` gets that wrong, so it won't work there yet, but can be fixed.
