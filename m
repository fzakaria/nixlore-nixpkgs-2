From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dolphin-emu-primehack: init at 1.0.5
Date: Wed, 17 Nov 2021 02:33:57 +0000
Message-ID: <145199.rc750836494@nixpkgs.nixlore.dev>
In-Reply-To: <145199.patch.76799f3bc5bb@nixpkgs.nixlore.dev>
References: <145199@nixpkgs.nixlore.dev> <145199.patch.76799f3bc5bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145199#discussion_r750836494
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/emulators/dolphin-emu/primehack.nix b/pkgs/misc/emulators/dolphin-emu/primehack.nix
> @@ -0,0 +1,161 @@
> [...]
> +  '' + lib.optionalString stdenv.isDarwin ''
> +    sed -i -e 's,if(NOT APPLE),if(true),g' CMakeLists.txt
> +    sed -i -e 's,if(LIBUSB_FOUND AND NOT APPLE),if(LIBUSB_FOUND),g' \
> +      CMakeLists.txt
> +  '';
> +
> +  postInstall = ''
> +    cp -r ${desktopItem}/share/applications $out/share

Please use copyDesktopItems instead.
