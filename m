From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [staging] setup.sh: Support XDG_DATA_DIRS (bash completion in nix-shell)
Date: Wed, 18 Nov 2020 23:36:16 +0000
Message-ID: <103501.rc526493658@nixpkgs.nixlore.dev>
In-Reply-To: <103501.patch.be7609972244@nixpkgs.nixlore.dev>
References: <103501@nixpkgs.nixlore.dev> <103501.patch.be7609972244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103501#discussion_r526493658
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
> @@ -602,9 +606,11 @@ fi
>  
>  PATH="${_PATH-}${_PATH:+${PATH:+:}}$PATH"
>  HOST_PATH="${_HOST_PATH-}${_HOST_PATH:+${HOST_PATH:+:}}$HOST_PATH"
> +export XDG_DATA_DIRS="${_XDG_DATA_DIRS-}${_XDG_DATA_DIRS:+${XDG_DATA_DIRS:+:}}${XDG_DATA_DIRS-}"

Is this going to affect wrapGAppsHook or wrapQtAppsHook in any way?
