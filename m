From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ausweisapp: init module with firewall option
Date: Mon, 11 Oct 2021 12:47:18 +0000
Message-ID: <136726.rc726086066@nixpkgs.nixlore.dev>
In-Reply-To: <136726.patch.b20df24e2c3a@nixpkgs.nixlore.dev>
References: <136726@nixpkgs.nixlore.dev> <136726.patch.b20df24e2c3a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136726#discussion_r726086066
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/ausweisapp.nix b/nixos/modules/programs/ausweisapp.nix
> @@ -0,0 +1,32 @@
> [...]
> +      default = false;
> +      type = lib.types.bool;
> +    };
> +  };
> +
> +  config = mkIf cfg.enable {
> +    environment.systemPackages = with pkgs; [ AusweisApp2 ];
> +    networking.firewall.allowedUDPPorts = if cfg.withSaC then [ 24727 ] else [];

```suggestion
    networking.firewall.allowedUDPPorts = lib.optionals cfg.withSaC [ 24727 ];
```
