From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mchprs: init at 0.4.1, nixos/mchprs: init module
Date: Sun, 02 Jul 2023 21:24:19 +0000
Message-ID: <240913.rc1249790728@nixpkgs.nixlore.dev>
In-Reply-To: <240913.patch.04c830db01dc@nixpkgs.nixlore.dev>
References: <240913@nixpkgs.nixlore.dev> <240913.patch.04c830db01dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240913#discussion_r1249790728
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/games/mchprs.nix b/nixos/modules/services/games/mchprs.nix
> @@ -0,0 +1,343 @@
> [...]
> +  settingsFormat = pkgs.formats.toml { };
> +
> +  whitelistFile = pkgs.writeText "whitelist.json"
> +    (builtins.toJSON
> +      (mapAttrsToList (n: v: { name = n; uuid = v; }) cfg.whitelist.list));
> +
> +  configToml =
> +    filterAttrs (n: _: !(elem n [ "address" "port" ])) cfg.settings //

```suggestion
    (removeAttrs cfg.settings [ "address" "port" ]) //
```
