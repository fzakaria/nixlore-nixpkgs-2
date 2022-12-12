From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/{firewall, nat}: add a nftables based implementation
Date: Mon, 12 Dec 2022 13:10:22 +0000
Message-ID: <203011.rc1045809780@nixpkgs.nixlore.dev>
In-Reply-To: <203011.patch.a43c7b2a70da@nixpkgs.nixlore.dev>
References: <203011@nixpkgs.nixlore.dev> <203011.patch.a43c7b2a70da@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203011#discussion_r1045809780
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/nat-iptables.nix b/nixos/modules/services/networking/nat-iptables.nix
> @@ -0,0 +1,193 @@
> [...]
> +    };
> +
> +  };
> +
> +
> +  ###### implementation
> +
> +  config = mkIf (!config.networking.nftables.enable) (mkMerge [

```suggestion
  config = mkIf (!config.networking.nftables.enable)
    (mkMerge [
```
this threw me a bit off, I would normally expect this
