From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/logiops: init
Date: Thu, 28 Jul 2022 13:26:15 +0000
Message-ID: <167388.rc932216569@nixpkgs.nixlore.dev>
In-Reply-To: <167388.patch.35fd7b08ab84@nixpkgs.nixlore.dev>
References: <167388@nixpkgs.nixlore.dev> <167388.patch.35fd7b08ab84@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167388#discussion_r932216569
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/logiops/default.nix b/nixos/modules/hardware/logiops/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +  config = mkIf cfg.enable {
> +    services.udev.packages = [ pkgs.logitech-udev-rules ];
> +    environment.etc."logid.cfg".source =
> +      (pkgs.formats.libconfig { }).generate "logid.cfg" cfg.settings;
> +
> +    systemd.packages = [ cfg.package ];
> +    systemd.services.logid.wantedBy = [ "multi-user.target" ];
> +  };

```suggestion
  };

  meta.maintainers = with maintainers; [ ckie ];
```
