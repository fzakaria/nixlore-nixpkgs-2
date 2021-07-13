From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/kea: init
Date: Tue, 13 Jul 2021 22:49:22 +0000
Message-ID: <129980.rc669160456@nixpkgs.nixlore.dev>
In-Reply-To: <129980.patch.caf70ceed4f6@nixpkgs.nixlore.dev>
References: <129980@nixpkgs.nixlore.dev> <129980.patch.caf70ceed4f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129980#discussion_r669160456
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/kea.nix b/nixos/modules/services/networking/kea.nix
> @@ -0,0 +1,363 @@
> [...]
> +      DynamicUser = true;
> +      User = "kea";
> +      ConfigurationDirectory = "kea";
> +      RuntimeDirectory = "kea";
> +      StateDirectory = "kea";
> +      UMask = "0077";
> +    };
> +  in mkIf cfg.enable (mkMerge [

```suggestion
  in mkIf (cfg.ctrl-agent.enable or cfg.dhcp4.enable or cfg.dhcp6.enable or cfg.dhcp-ddns.enable) (mkMerge [
```

Maybe this would be better?
