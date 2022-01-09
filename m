From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] extra-cmake-modules: Use associative array to recognize paths
Date: Sun, 09 Jan 2022 14:33:38 +0000
Message-ID: <154136.rc780789309@nixpkgs.nixlore.dev>
In-Reply-To: <154136.patch.194b23e6db7a@nixpkgs.nixlore.dev>
References: <154136@nixpkgs.nixlore.dev> <154136.patch.194b23e6db7a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154136#discussion_r780789309
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/kde-frameworks/extra-cmake-modules/setup-hook.sh b/pkgs/development/libraries/kde-frameworks/extra-cmake-modules/setup-hook.sh
> @@ -59,19 +59,15 @@ xdgDataSubdirs=( \
>      "wallpapers" "applications" "desktop-directories" "mime" "appdata" "dbus-1" \
>  )
>  
> -ecmHostPathSeen=( )
> +declare -gA ecmHostPath

nit: how about `ecmSeenHostPaths`
I would like to add an `s` to the variable since it's an array.
I also liked the fact that `Seen` was included in the name to mark as the path as seen.
It's entirely a matter of style, so if you feel strongly around it, feel free to ignore.
