From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rambox: fix libindicator and screenshare, add wayland support
Date: Sun, 15 Oct 2023 04:26:40 +0000
Message-ID: <246852.rc1359758080@nixpkgs.nixlore.dev>
In-Reply-To: <246852.patch.a06e8f4d3bb2@nixpkgs.nixlore.dev>
References: <246852@nixpkgs.nixlore.dev> <246852.patch.a06e8f4d3bb2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246852#discussion_r1359758080
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/rambox/default.nix b/pkgs/applications/networking/instant-messengers/rambox/default.nix
> @@ -20,15 +32,35 @@ let
> [...]
> +  '';
> +
> +  postFixup = ''
> +    makeWrapper ${electron}/bin/electron $out/bin/${pname} \
> +      --add-flags $out/share/${pname}/resources/app.asar \
> +       ${lib.optionalString stdenv.isLinux ''
> +        --prefix PATH : ${lib.makeBinPath [ alsa-utils ]} \
> +        --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ stdenv.cc.cc libappindicator-gtk3 libdrm libpulseaudio pipewire ]} \

Why cc
