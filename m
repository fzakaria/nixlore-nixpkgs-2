From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/bcg: init module, nixos/mqtt2influxdb: init module
Date: Wed, 05 Jul 2023 23:48:12 +0000
Message-ID: <228288.rc1253761978@nixpkgs.nixlore.dev>
In-Reply-To: <228288.patch.dd4eec64aba5@nixpkgs.nixlore.dev>
References: <228288@nixpkgs.nixlore.dev> <228288.patch.dd4eec64aba5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228288#discussion_r1253761978
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/bcg.nix b/nixos/modules/services/misc/bcg.nix
> @@ -0,0 +1,176 @@
> [...]
> +      };
> +    };
> +  };
> +
> +  config = mkIf cfg.enable {
> +    environment.systemPackages = [
> +      pkgs.python3Packages.bcg
> +      pkgs.python3Packages.bch

```suggestion
    environment.systemPackages = with pkgs; [
      python3Packages.bcg
      python3Packages.bch
```
nit
