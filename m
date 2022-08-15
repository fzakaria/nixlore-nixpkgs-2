From: "necrophcodr" <necrophcodr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darkplaces: init at unstable-2022-05-10
Date: Mon, 15 Aug 2022 19:15:57 +0000
Message-ID: <176955.rc946049747@nixpkgs.nixlore.dev>
In-Reply-To: <176955.rc945660361@nixpkgs.nixlore.dev>
References: <176955@nixpkgs.nixlore.dev> <176955.rc945660361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176955#discussion_r946049747
X-GitHub-Login: necrophcodr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/darkplaces/default.nix b/pkgs/games/darkplaces/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +    runHook postInstall
> +  '';
> +
> +  postFixup = ''
> +    patchelf \
> +      --add-needed ${libvorbis}/lib/libvorbisfile.so \
> +      --add-needed ${libvorbis}/lib/libvorbis.so \
> +      $out/bin/darkplaces

Additionally, if I do NOT patch it in using this method and try to just add it as a build dependency, it doesn't seem to properly include the libvorbis and libvorbisfile support, and no .ogg music files will play.
