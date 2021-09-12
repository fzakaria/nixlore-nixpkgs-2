From: "mikroskeem" <mikroskeem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] quakespasm: add SDL2 support; add Darwin support
Date: Sun, 12 Sep 2021 12:35:35 +0000
Message-ID: <128669.rc706831306@nixpkgs.nixlore.dev>
In-Reply-To: <128669.patch.6ab2033765f4@nixpkgs.nixlore.dev>
References: <128669@nixpkgs.nixlore.dev> <128669.patch.6ab2033765f4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128669#discussion_r706831306
X-GitHub-Login: mikroskeem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/quakespasm/default.nix b/pkgs/games/quakespasm/default.nix
> @@ -1,27 +1,78 @@
> [...]
> +    mkdir -p $out/Applications/Quake.app/Contents/Resources
> +    cp ../MacOSX/Info.plist $out/Applications/Quake.app/Contents/
> +    cp ../MacOSX/QuakeSpasm.icns $out/Applications/Quake.app/Contents/Resources/
> +    cp -r ../MacOSX/English.lproj $out/Applications/Quake.app/Contents/Resources/
> +    ln -sf $out/bin/quake $out/Applications/Quake.app/Contents/MacOS/quake
> +
> +    substituteInPlace $out/Applications/Quake.app/Contents/Info.plist \
> +      --replace '>''${EXECUTABLE_NAME}' '>quake'

Escaping hell, needs better solution.
