From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darkplaces: init at unstable-2022-05-10
Date: Tue, 16 Aug 2022 09:34:58 +0000
Message-ID: <176955.rc946548822@nixpkgs.nixlore.dev>
In-Reply-To: <176955.rc945660361@nixpkgs.nixlore.dev>
References: <176955@nixpkgs.nixlore.dev> <176955.rc945660361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176955#discussion_r946548822
X-GitHub-Login: SuperSandro2000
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

yeah, then we need patchelf but patchelf shouldn't require absolute paths.
