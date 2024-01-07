From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] xrdp: add support for audio
Date: Sun, 07 Jan 2024 14:24:24 +0000
Message-ID: <247256.rc1444015740@nixpkgs.nixlore.dev>
In-Reply-To: <247256.patch.03e575b0bb7d@nixpkgs.nixlore.dev>
References: <247256@nixpkgs.nixlore.dev> <247256.patch.03e575b0bb7d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247256#discussion_r1444015740
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/remote/xrdp/pulseaudio-module-xrdp/default.nix b/pkgs/applications/networking/remote/xrdp/pulseaudio-module-xrdp/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +    mv pulseaudio-* pulseaudio-src
> +    chmod +w -Rv pulseaudio-src
> +    cp ${pulseaudio.dev}/include/pulse/config.h pulseaudio-src
> +    configureFlags="$configureFlags PULSE_DIR=$(realpath ./pulseaudio-src)"
> +  '';
> +
> +  installPhase = ''
> +    mkdir -p $out/lib/pulseaudio/modules $out/libexec/pulsaudio-xrdp-module $out/etc/xdg/autostart

Missing the `preInstall` and `postInstall` hooks.
