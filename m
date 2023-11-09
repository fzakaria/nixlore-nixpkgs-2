From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mcontrolcenter: init at 0.4.1
Date: Thu, 09 Nov 2023 14:44:40 +0000
Message-ID: <251816.rc1388109383@nixpkgs.nixlore.dev>
In-Reply-To: <251816.patch.78b494c6a154@nixpkgs.nixlore.dev>
References: <251816@nixpkgs.nixlore.dev> <251816.patch.78b494c6a154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251816#discussion_r1388109383
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/mcontrolcenter/derivation.nix b/pkgs/os-specific/linux/mcontrolcenter/derivation.nix
> @@ -0,0 +1,62 @@
> [...]
> +    install -Dm644  $src/resources/mcontrolcenter.svg $out/share/icons/hicolor/32x32/apps/mcontrolcenter.svg
> +    install -Dm644 $src/src/helper/mcontrolcenter-helper.conf $out/share/dbus-1/system.d/mcontrolcenter-helper.conf
> +    mkdir -p $out/share/dbus-1/system-services
> +    echo "[D-BUS Service]" >> $out/share/dbus-1/system-services/mcontrolcenter.helper.service
> +    echo "Name=mcontrolcenter.helper" >> $out/share/dbus-1/system-services/mcontrolcenter.helper.service
> +    echo "Exec=$out/libexec/mcontrolcenter-helper" >> $out/share/dbus-1/system-services/mcontrolcenter.helper.service
> +    echo "User=root" >> $out/share/dbus-1/system-services/mcontrolcenter.helper.service
> +  '';

```suggestion
    runHook postInstall
  '';
```
