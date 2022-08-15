From: "necrophcodr" <necrophcodr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darkplaces: init at unstable-2022-05-10
Date: Mon, 15 Aug 2022 19:14:59 +0000
Message-ID: <176955.rc946048967@nixpkgs.nixlore.dev>
In-Reply-To: <176955.rc945660361@nixpkgs.nixlore.dev>
References: <176955@nixpkgs.nixlore.dev> <176955.rc945660361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176955#discussion_r946048967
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

@SuperSandro2000 this doesn't really seem to work. I think it needs the full package path? Maybe I'm just doing something weird, but it doesn't appear to work.
