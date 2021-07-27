From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubernetes.addons.dns: make corefile configurable
Date: Tue, 27 Jul 2021 15:06:24 +0000
Message-ID: <128886.rc677543040@nixpkgs.nixlore.dev>
In-Reply-To: <128886.patch.ed62c1c66318@nixpkgs.nixlore.dev>
References: <128886@nixpkgs.nixlore.dev> <128886.patch.ed62c1c66318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128886#discussion_r677543040
X-GitHub-Login: nh2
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

I think it might be better to write:

```suggestion
          kubernetes \${config.services.kubernetes.addons.dns.clusterDomain} in-addr.arpa ip6.arpa {
```

so that the example shown in the manual can be literally pasted into your own config (currently `cfg` would not be in scope for that).

(For that it'd be handy if the `ports` were also a config options, so we could do the same there, but unfortunately they aren't, so we can't and changing that is out of the scope of this PR.)
