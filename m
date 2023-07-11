From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fs2-knossos: init at 0.14.3
Date: Tue, 11 Jul 2023 12:03:32 +0000
Message-ID: <236650.rc1259635400@nixpkgs.nixlore.dev>
In-Reply-To: <236650.patch.808230e172a8@nixpkgs.nixlore.dev>
References: <236650@nixpkgs.nixlore.dev> <236650.patch.808230e172a8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236650#discussion_r1259635400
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

Can't we use patchelf to load this? LD_LIBRARY_PATH is dirty nad often causes issues
