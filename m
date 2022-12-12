From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/{firewall, nat}: add a nftables based implementation
Date: Mon, 12 Dec 2022 13:08:46 +0000
Message-ID: <203011.rc1045808355@nixpkgs.nixlore.dev>
In-Reply-To: <203011.patch.a43c7b2a70da@nixpkgs.nixlore.dev>
References: <203011@nixpkgs.nixlore.dev> <203011.patch.a43c7b2a70da@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203011#discussion_r1045808355
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/nat-nftables.nix b/nixos/modules/services/networking/nat-nftables.nix
> @@ -0,0 +1,187 @@
> [...]
> +    ];
> +
> +    networking.nftables.ruleset = ''
> +      table ip nixos-nat {
> +        ${mkTable {
> +          ipVer = "ip";
> +          inherit dest;
> +          inherit ipSet;

```suggestion
          inherit dest ipSet;
```
