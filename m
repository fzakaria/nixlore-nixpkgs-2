From: "m-bdf" <m-bdf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dbus: support dbus-broker
Date: Sat, 05 Nov 2022 14:51:47 +0000
Message-ID: <122547.rc1014645462@nixpkgs.nixlore.dev>
In-Reply-To: <122547.patch.0da738918233@nixpkgs.nixlore.dev>
References: <122547@nixpkgs.nixlore.dev> <122547.patch.0da738918233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122547#discussion_r1014645462
X-GitHub-Login: m-bdf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/system/dbus.nix b/nixos/modules/services/system/dbus.nix
> @@ -189,13 +189,30 @@ in
> [...]
> +        aliases = [
> +          "dbus.service"
> +        ];
> +        # Don't restart dbus. Bad things tend to happen if we do.
> +        reloadIfChanged = true;
> +        restartTriggers = [
> +            configDir
> +          ];

```suggestion
        restartTriggers = [
          configDir
        ];
```
