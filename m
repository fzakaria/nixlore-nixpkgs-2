From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/bluetooth: add support for disabling plugins
Date: Thu, 11 Feb 2021 08:07:14 +0000
Message-ID: <112493.rc574307715@nixpkgs.nixlore.dev>
In-Reply-To: <112493.patch.fe109b7b2998@nixpkgs.nixlore.dev>
References: <112493@nixpkgs.nixlore.dev> <112493.patch.fe109b7b2998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112493#discussion_r574307715
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/bluetooth.nix b/nixos/modules/services/hardware/bluetooth.nix
> @@ -38,88 +60,81 @@ in {
> [...]
> +            "--noplugin=${concatStringsSep "," cfg.disabledPlugins}";
> +        in
> +        {
> +          wantedBy = [ "bluetooth.target" ];
> +          aliases = [ "dbus-org.bluez.service" ];
> +          serviceConfig.ExecStart = [
> +            ""
> +            "${package}/libexec/bluetooth/bluetoothd ${concatStringsSep " " args}"

```suggestion
            "${package}/libexec/bluetooth/bluetoothd ${lib.escapeShellArgs args}"
```
