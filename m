From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gobgpd: init at 2.26.0
Date: Sat, 30 Jan 2021 16:32:02 +0000
Message-ID: <111316.rc567273031@nixpkgs.nixlore.dev>
In-Reply-To: <111316.patch.45cffe798503@nixpkgs.nixlore.dev>
References: <111316@nixpkgs.nixlore.dev> <111316.patch.45cffe798503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111316#discussion_r567273031
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/gobgpd.nix b/nixos/modules/services/networking/gobgpd.nix
> @@ -0,0 +1,74 @@
> [...]
> +      '';
> +    };
> +  };
> +
> +  config = mkIf (cfg.enable) {
> +    environment.systemPackages = [ cfg.package ];
> +    environment.etc."gobgpd.conf".source =
> +      format.generate "gobgpd.conf" cfg.settings;

```suggestion
    environment.etc."gobgpd.conf".source = format.generate "gobgpd.conf" cfg.settings;
```
