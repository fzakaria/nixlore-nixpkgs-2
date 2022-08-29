From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/k3s: streamline HA setup
Date: Mon, 29 Aug 2022 14:41:58 +0000
Message-ID: <185231.rc957431819@nixpkgs.nixlore.dev>
In-Reply-To: <185231.patch.60e0d3d73670@nixpkgs.nixlore.dev>
References: <185231@nixpkgs.nixlore.dev> <185231.patch.60e0d3d73670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185231#discussion_r957431819
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/k3s/multi-node.nix b/nixos/tests/k3s/multi-node.nix
> @@ -65,14 +65,38 @@ import ../make-test-python.nix ({ pkgs, ... }:
> [...]
> +          clusterInit = false;
> +          extraFlags = "--no-deploy coredns,servicelb,traefik,local-storage,metrics-server --pause-image test.local/pause:local --node-ip 192.168.1.3";
> +        };
> +        networking.firewall.allowedTCPPorts = [ 2379 2380 6443 ];
> +        networking.firewall.allowedUDPPorts = [ 8472 ];
> +        networking.firewall.trustedInterfaces = [ "flannel.1" ];
> +        networking.useDHCP = false;
> +        networking.defaultGateway = "192.168.1.3";

```suggestion
        networking.defaultGateway = "192.168.1.3";
```
Why gateway is itself? In case this is not needed. It shouldn't be included then?
