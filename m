From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fs2-knossos: init at 0.14.3
Date: Wed, 09 Aug 2023 11:32:31 +0000
Message-ID: <236650.rc1288346099@nixpkgs.nixlore.dev>
In-Reply-To: <236650.rc1259635400@nixpkgs.nixlore.dev>
References: <236650@nixpkgs.nixlore.dev> <236650.rc1259635400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236650#discussion_r1288346099
X-GitHub-Login: SuperSandro2000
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

Are we downloading an AppImage? We should unpack that and then just patch the python code instead.
