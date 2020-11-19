From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [staging] setup.sh: Support XDG_DATA_DIRS (bash completion in nix-shell)
Date: Thu, 19 Nov 2020 23:59:32 +0000
Message-ID: <103501.rc527283131@nixpkgs.nixlore.dev>
In-Reply-To: <103501.rc526493658@nixpkgs.nixlore.dev>
References: <103501@nixpkgs.nixlore.dev> <103501.rc526493658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103501#discussion_r527283131
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
> @@ -602,9 +606,11 @@ fi
>  
>  PATH="${_PATH-}${_PATH:+${PATH:+:}}$PATH"
>  HOST_PATH="${_HOST_PATH-}${_HOST_PATH:+${HOST_PATH:+:}}$HOST_PATH"
> +export XDG_DATA_DIRS="${_XDG_DATA_DIRS-}${_XDG_DATA_DIRS:+${XDG_DATA_DIRS:+:}}${XDG_DATA_DIRS-}"

Well it's still set during `fixupPhase` but it doesn't affect the wrapper writing functions. Although, it can affect call sites if they are like `wrapProgram --set XDG_DATA_DIRS $XDG_DATA_DIRS`, so expanding `$XDG_DATA_DIRS` before invoking `wrapProgram`, but I don't think we have that?
