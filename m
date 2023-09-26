From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] xrdp: add support for audio
Date: Tue, 26 Sep 2023 23:31:28 +0000
Message-ID: <247256.rc1337875667@nixpkgs.nixlore.dev>
In-Reply-To: <247256.patch.03e575b0bb7d@nixpkgs.nixlore.dev>
References: <247256@nixpkgs.nixlore.dev> <247256.patch.03e575b0bb7d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247256#discussion_r1337875667
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/remote/xrdp/pulseaudio-module-xrdp/default.nix b/pkgs/applications/networking/remote/xrdp/pulseaudio-module-xrdp/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +    chmod +w -Rv pulseaudio-src
> +    cp ${pulseaudio.config}/config.h pulseaudio-src
> +    configureFlags="$configureFlags PULSE_DIR=$(realpath ./pulseaudio-src)"
> +  '';
> +
> +  installPhase = ''
> +    mkdir $out/lib/pulseaudio/modules $out/libexec/pulsaudio-xrdp-module $out/etc/xdg/autostart -p
> +    install -m 755 src/.libs/*.so $out/lib/pulseaudio/modules

```suggestion
    install -m 755 src/.libs/*${stdenv.hostPlatform.extensions.sharedLibrary} $out/lib/pulseaudio/modules
```
