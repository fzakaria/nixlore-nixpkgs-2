From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tuxedo-touchpad-switch: init at 1.0.7
Date: Mon, 01 May 2023 00:59:24 +0000
Message-ID: <229145.rc1181330683@nixpkgs.nixlore.dev>
In-Reply-To: <229145.patch.9d079db91725@nixpkgs.nixlore.dev>
References: <229145@nixpkgs.nixlore.dev> <229145.patch.9d079db91725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229145#discussion_r1181330683
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/drivers/tuxedo-touchpad-switch/default.nix b/pkgs/misc/drivers/tuxedo-touchpad-switch/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +    mkdir -p $out/lib/udev/rules.d
> +    mkdir -p $out/usr/share/gdm/greeter/autostart
> +    mv tuxedo-touchpad-switch $out/bin/tuxedo-touchpad-switch
> +    mv /build/source/res/tuxedo-touchpad-switch-lockfile $out/etc/tuxedo-touchpad-switch-lockfile
> +    mv /build/source/res/99-tuxedo-touchpad-switch.rules $out/lib/udev/rules.d/99-tuxedo-touchpad-switch.rules
> +    mv /build/source/res/tuxedo-touchpad-switch.desktop $out/usr/share/gdm/greeter/autostart/tuxedo-touchpad-switch.desktop
> +    cp $out/usr/share/gdm/greeter/autostart/tuxedo-touchpad-switch.desktop $out/etc/xdg/autostart/
> +  '';

```suggestion
  # default install target assumes FHS paths
  installPhase = ''
    runHook preInstall

    install -Dm555 tuxedo-touchpad-switch -t $out/bin
    install -Dm444 ../res/99-tuxedo-touchpad-switch.rules -t $out/lib/udev/rules.d
    install -Dm444 ../res/tuxedo-touchpad-switch-lockfile -t $out/etc
    install -Dm444 ../res/tuxedo-touchpad-switch.desktop -t $out/share/gdm/greeter/autostart
    install -Dm444 ../res/tuxedo-touchpad-switch.desktop -t $out/etc/xdg/autostart

    runHook postInstall
  '';
```
