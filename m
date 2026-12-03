From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rambox: fix libindicator and screenshare, add wayland support
Date: Thu, 03 Dec 2026 15:28:19 +0000
Message-ID: <246852.rc4787022350@nixpkgs.nixlore.dev>
In-Reply-To: <246852.patch.a06e8f4d3bb2@nixpkgs.nixlore.dev>
References: <246852@nixpkgs.nixlore.dev> <246852.patch.a06e8f4d3bb2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246852#discussion_r4787022350
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/rambox/default.nix b/pkgs/applications/networking/instant-messengers/rambox/default.nix
> @@ -20,15 +32,35 @@ let
> [...]
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mkdir -p $out/bin $out/share/${pname} $out/share/applications
> +    cp -a ${appimageContents}/{locales,resources} $out/share/${pname}
> +    cp -a ${appimageContents}/usr/share/icons $out/share
> +    cp -a ${appimageContents}/rambox.desktop $out/share/applications/${pname}.desktop

Syncing the nix made desktop file with the one from the AppImage in https://github.com/NixOS/nixpkgs/pull/597084
