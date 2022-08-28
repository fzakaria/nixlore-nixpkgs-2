From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] klipper: additional config options
Date: Sun, 28 Aug 2022 21:15:43 +0000
Message-ID: <188273.rc956782807@nixpkgs.nixlore.dev>
In-Reply-To: <188273.patch.849c40b5f507@nixpkgs.nixlore.dev>
References: <188273@nixpkgs.nixlore.dev> <188273.patch.849c40b5f507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188273#discussion_r956782807
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/klipper.nix b/nixos/modules/services/misc/klipper.nix
> @@ -118,14 +160,36 @@ in
> [...]
> +                cp ${printerConfigFile} ${printerConfigPath}
> +                chmod +w ${printerConfigPath}
> +              }
> +            ''}
> +            ${lib.optionalString (cfg.gcodeFolder != null) ''
> +              [ -e ${cfg.gcodeFolder} ] || {
> +                mkdir -p ${cfg.gcodeFolder}
> +              }

```suggestion
              mkdir -p ${cfg.gcodeFolder}
```
``mkdir -p`` should be a noop when the directory exists.
