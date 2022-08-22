From: "yajo" <yajo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/k3s: streamline HA setup
Date: Mon, 22 Aug 2022 10:28:25 +0000
Message-ID: <185231.rc951272443@nixpkgs.nixlore.dev>
In-Reply-To: <185231.rc939669912@nixpkgs.nixlore.dev>
References: <185231@nixpkgs.nixlore.dev> <185231.rc939669912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185231#discussion_r951272443
X-GitHub-Login: yajo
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

I deliberately didn't add that option because it depends a lot on how you want to configure the firewall.

The linked docs explain that some ports you opened shouldn't be world-reachable. Instead, most ports should be only reachable among nodes. ⚠️ Beware if that's the setup you're deploying in production!

To properly set up the firewall connections, we need to know other nodes' IPs. That fits better in multi-node deployment tools such as nixops or similar.

So, for now, I'll leave the firewall setup to the sysadmin.
