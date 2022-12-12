From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/{firewall, nat}: add a nftables based implementation
Date: Mon, 12 Dec 2022 13:09:52 +0000
Message-ID: <203011.rc1045809318@nixpkgs.nixlore.dev>
In-Reply-To: <203011.patch.a43c7b2a70da@nixpkgs.nixlore.dev>
References: <203011@nixpkgs.nixlore.dev> <203011.patch.a43c7b2a70da@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203011#discussion_r1045809318
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/nat-iptables.nix b/nixos/modules/services/networking/nat-iptables.nix
> @@ -0,0 +1,193 @@
> [...]
> +    (mkIf config.networking.nat.enable {
> +
> +      networking.firewall = mkIf config.networking.firewall.enable {
> +        extraCommands = setupNat;
> +        extraStopCommands = flushNat;
> +      };
> +
> +      systemd.services = mkIf (!config.networking.firewall.enable) { nat = {

```suggestion
      systemd.services = mkIf (!config.networking.firewall.enable) {
        nat = {
```
a more standard formatting would look like this
