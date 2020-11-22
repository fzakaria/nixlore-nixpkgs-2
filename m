From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [staging] setup.sh: Support XDG_DATA_DIRS (bash completion in nix-shell)
Date: Sun, 22 Nov 2020 14:18:39 +0000
Message-ID: <103501.rc528341958@nixpkgs.nixlore.dev>
In-Reply-To: <103501.rc526493658@nixpkgs.nixlore.dev>
References: <103501@nixpkgs.nixlore.dev> <103501.rc526493658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103501#discussion_r528341958
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
> @@ -602,9 +606,11 @@ fi
>  
>  PATH="${_PATH-}${_PATH:+${PATH:+:}}$PATH"
>  HOST_PATH="${_HOST_PATH-}${_HOST_PATH:+${HOST_PATH:+:}}$HOST_PATH"
> +export XDG_DATA_DIRS="${_XDG_DATA_DIRS-}${_XDG_DATA_DIRS:+${XDG_DATA_DIRS:+:}}${XDG_DATA_DIRS-}"

Yeah, `wrapGAppsHook` uses different environment variables for populating `XDG_DATA_DIRS` for wrapper. So unless one of those variables is populated from `XDG_DATA_DIRS` (do not see any such thing when `grep`ing `sh` files for `XDG_DATA_DIRS` so it would have to be indirectly through some program).

The only possible issue that comes to mind is that it further distances the build environment from the runtime one, possibly obscuring some missing dependencies until runtime (i.e. `(install)CheckPhase` passes but program will crash at runtime). But perhaps the difference is huge enough already so this might not be so much worse in proportion.
