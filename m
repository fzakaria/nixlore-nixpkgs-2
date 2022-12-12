From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/{firewall, nat}: add a nftables based implementation
Date: Mon, 12 Dec 2022 13:08:11 +0000
Message-ID: <203011.rc1045807780@nixpkgs.nixlore.dev>
In-Reply-To: <203011.patch.a43c7b2a70da@nixpkgs.nixlore.dev>
References: <203011@nixpkgs.nixlore.dev> <203011.patch.a43c7b2a70da@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203011#discussion_r1045807780
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/nat.nix b/nixos/modules/services/networking/nat.nix
> @@ -276,92 +162,46 @@ in
> [...]
> -        extraCommands = setupNat;
> -        extraStopCommands = flushNat;
> +  ###### common configs
> +
> +  config = mkIf config.networking.nat.enable {
> +
> +    assertions = [
> +      { assertion = cfg.enableIPv6           -> config.networking.enableIPv6;

```suggestion
      { assertion = cfg.enableIPv6 -> config.networking.enableIPv6;
```
we don't usually do this
