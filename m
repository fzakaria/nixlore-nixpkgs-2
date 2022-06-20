From: "Rotaerk" <Rotaerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] godot3: refactor, rename from godot, and add mono builds
Date: Mon, 20 Jun 2022 18:09:55 +0000
Message-ID: <177578.rc901916146@nixpkgs.nixlore.dev>
In-Reply-To: <177578.rc901157109@nixpkgs.nixlore.dev>
References: <177578@nixpkgs.nixlore.dev> <177578.rc901157109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177578#discussion_r901916146
X-GitHub-Login: Rotaerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/godot/default.nix b/pkgs/development/tools/godot/default.nix
> @@ -65,39 +83,76 @@ stdenv.mkDerivation rec {
> [...]
> -    mkdir -p "$man/share/man/man6"
> -    cp misc/dist/linux/godot.6 "$man/share/man/man6/"
> +    share="$out"/share
> +    mkdir -p "$share/"{applications,icons/hicolor/scalable/apps}
> +    cp misc/dist/linux/org.godotengine.Godot.desktop "$share"/applications
> +    cp icon.svg "$share"/icons/hicolor/scalable/apps/godot.svg
> +    cp icon.png "$share"/icons/godot.png
> +    substituteInPlace "$share"/applications/org.godotengine.Godot.desktop --replace "Exec=godot" "Exec=\"$out/bin/$pname\""

When I said "this is not a refactor", I was referring to the 4 lines of script this comment is targeting.  Specifically, the steps for copying the .desktop file and icons, and then tweaking the godot path within the shortcut ... are not a refactor.  I copied them from the pre-existing version of the godot derivation.
