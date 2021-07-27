From: "scvalex" <scvalex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubernetes.addons.dns: make corefile configurable
Date: Tue, 27 Jul 2021 15:49:06 +0000
Message-ID: <128886.rc677581940@nixpkgs.nixlore.dev>
In-Reply-To: <128886.rc677543040@nixpkgs.nixlore.dev>
References: <128886@nixpkgs.nixlore.dev> <128886.rc677543040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128886#discussion_r677581940
X-GitHub-Login: scvalex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/cluster/kubernetes/addons/dns.nix b/nixos/modules/services/cluster/kubernetes/addons/dns.nix
> @@ -60,6 +60,45 @@ in {
> [...]
> +          reload
> +          loadbalance
> +        }";
> +      defaultText = "
> +        .:${toString ports.dns} {
> +          errors
> +          health :${toString ports.health}
> +          kubernetes \${cfg.clusterDomain} in-addr.arpa ip6.arpa {

Changed.
