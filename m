From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libgphoto2: update udev rules version
Date: Wed, 19 Apr 2023 19:16:25 +0000
Message-ID: <227122.rc1171759536@nixpkgs.nixlore.dev>
In-Reply-To: <227122.rc1171756615@nixpkgs.nixlore.dev>
References: <227122@nixpkgs.nixlore.dev> <227122.rc1171756615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227122#discussion_r1171759536
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libgphoto2/default.nix b/pkgs/development/libraries/libgphoto2/default.nix
> @@ -58,10 +58,13 @@ stdenv.mkDerivation rec {
> [...]
>        ${executablePrefix}/lib/libgphoto2/print-camera-list \
> -          udev-rules version 175 group camera \
> -          >$out/lib/udev/rules.d/40-gphoto2.rules
> +          udev-rules version 201 group camera \
> +          >$out/lib/udev/rules.d/40-libgphoto2.rules
> +      ${executablePrefix}/lib/libgphoto2/print-camera-list \
> +          hwdb version 201 group camera \
> +          >$out/lib/udev/hwdb.d/20-gphoto.conf

https://man.archlinux.org/man/core/systemd/hwdb.7.en
> . hwdb files must have the extension .hwdb; other extensions are ignored.
