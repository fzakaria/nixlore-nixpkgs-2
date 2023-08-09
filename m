From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fs2-knossos: init at 0.14.3
Date: Wed, 09 Aug 2023 00:43:33 +0000
Message-ID: <236650.rc1287813644@nixpkgs.nixlore.dev>
In-Reply-To: <236650.rc1259635400@nixpkgs.nixlore.dev>
References: <236650@nixpkgs.nixlore.dev> <236650.rc1259635400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236650#discussion_r1287813644
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/fs2-knossos/default.nix b/pkgs/games/fs2-knossos/default.nix
> @@ -0,0 +1,133 @@
> [...]
> +
> +  postInstall = ''
> +    mkdir -p $out/share/{licenses/knossos,pixmaps}
> +    cp LICENSE $out/share/licenses/knossos
> +    cp NOTICE $out/share/licenses/knossos
> +    cp knossos/data/hlp.png $out/share/pixmaps/knossos.png
> +    # Preload openal or else it's not detected, unlike SDL...
> +    wrapProgram $out/bin/knossos --prefix LD_LIBRARY_PATH : ${libPath} --set LD_PRELOAD ${openal}/lib/libopenal.so.1

Unfortunately it looks like we can't, since this is entirely in python.
If it were a regular executable we could, but we can't in this case since we would need to patch either appimage or the python executable itself.
