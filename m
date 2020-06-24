From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixos: added navidrome service
Date: Wed, 24 Jun 2020 08:50:42 +0000
Message-ID: <91366.rc444743351@nixpkgs.nixlore.dev>
In-Reply-To: <91366.patch.024729f27c50@nixpkgs.nixlore.dev>
References: <91366@nixpkgs.nixlore.dev> <91366.patch.024729f27c50@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91366#discussion_r444743351
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/navidrome.nix b/nixos/modules/services/misc/navidrome.nix
> @@ -0,0 +1,196 @@
> [...]
> +  };
> +
> +  config = mkIf cfg.enable {
> +    systemd.tmpfiles.rules = [
> +      "d '${cfg.musicFolder}' '${cfg.musicFolderPermissions}' '${cfg.user}' '${cfg.group}' - -"
> +    ];
> +    
> +    systemd.services.navidrome = {

It would be a good idea to reuse the upstream's systemd [unit](https://github.com/deluan/navidrome/blob/ad725ac355798a78b1ca47b8bf25f46b1e95d374/contrib/navidrome.service).

You should modify the package to install `navidrome.service` in `$out/lib/systemd/system/`, then to use the unit you can do
```
  systemd.packages = [ pkgs.navidrome ];
```
in the NixOS configuration. Now you only need to set the properties like `environment` and `serviceConfig.User`.
