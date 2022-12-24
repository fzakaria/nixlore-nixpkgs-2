From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fixup GTK 4 dependents crashing in tests
Date: Sat, 24 Dec 2022 18:33:47 +0000
Message-ID: <207546.rc1056862144@nixpkgs.nixlore.dev>
In-Reply-To: <207546.patch.5851a072a5ba@nixpkgs.nixlore.dev>
References: <207546@nixpkgs.nixlore.dev> <207546.patch.5851a072a5ba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207546#discussion_r1056862144
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gtksourceview/5.x.nix b/pkgs/development/libraries/gtksourceview/5.x.nix
> @@ -86,10 +86,12 @@ stdenv.mkDerivation rec {
>    checkPhase = ''
>      runHook preCheck
>  
> -    XDG_DATA_DIRS="$XDG_DATA_DIRS:${shared-mime-info}/share" \
> -    xvfb-run -s '-screen 0 800x600x24' dbus-run-session \
> -      --config-file=${dbus}/share/dbus-1/session.conf \
> -      meson test --no-rebuild --print-errorlogs
> +    env \

(Why) do we need to use `env`?
