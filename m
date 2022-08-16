From: "hall" <hall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/k3s: streamline HA setup
Date: Tue, 16 Aug 2022 22:04:45 +0000
Message-ID: <185231.rc947287212@nixpkgs.nixlore.dev>
In-Reply-To: <185231.rc939669912@nixpkgs.nixlore.dev>
References: <185231@nixpkgs.nixlore.dev> <185231.rc939669912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185231#discussion_r947287212
X-GitHub-Login: hall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/cluster/k3s/default.nix b/nixos/modules/services/cluster/k3s/default.nix
> @@ -33,15 +33,38 @@ in
> [...]
> -      description = lib.mdDoc "The k3s server to connect to. This option only makes sense for an agent.";
> +      description = lib.mdDoc ''
> +        The k3s server to connect to.
> +
> +        Servers and agents need to communicate each other.
> +        Read [the networking docs][1] to know how to configure the firewall.
> +
> +        [1]: https://rancher.com/docs/k3s/latest/en/installation/installation-requirements/#networking

I'd like to see an `openFirewall` option here. If it helps, I've just recently setup an HA k3s cluster and these are the ports which had to be configured:
```nix
{
  networking.firewall = {
    allowedUDPPorts = [
      53 # dns
      8472 # cni (flannel vxlan)
    ];
    allowedTCPPorts = [
      10250 # metrics server
    ] ++ (lib.optionals (cfg.role == "server") [
      6443 # k8s api
      2379 # etcd client requests
      2380 # etcd peer communication
    ]);
  };
}
```
