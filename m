From: "SuperSamus" <SuperSamus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] duckstation: unstable-2022-08-22 -> unstable-2022-07-08
Date: Fri, 07 Oct 2022 14:07:51 +0000
Message-ID: <194910.rc990132192@nixpkgs.nixlore.dev>
In-Reply-To: <194910.rc990121297@nixpkgs.nixlore.dev>
References: <194910@nixpkgs.nixlore.dev> <194910.rc990121297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194910#discussion_r990132192
X-GitHub-Login: SuperSamus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/duckstation/default.nix b/pkgs/applications/emulators/duckstation/default.nix
> @@ -44,55 +41,55 @@ stdenv.mkDerivation rec {
> [...]
> +    substituteInPlace extras/linux-desktop-files/duckstation-qt.desktop \
> +      --replace "duckstation-qt" "duckstation" \
> +      --replace "TryExec=duckstation" "tryExec=duckstation-qt" \
> +      --replace "Exec=duckstation" "Exec=duckstation-qt"
> +    substituteInPlace extras/linux-desktop-files/duckstation-nogui.desktop \
> +      --replace "duckstation-nogui" "duckstation" \
> +      --replace "TryExec=duckstation" "tryExec=duckstation-nogui" \
> +      --replace "Exec=duckstation" "Exec=duckstation-nogui"

It'll get removed next version (which removes the desktop files completely from the repo, meaning they'll be created with `makeDesktopItems`).
