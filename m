From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wgautomesh: init at 0.1.0
Date: Thu, 30 Mar 2023 07:17:46 +0000
Message-ID: <223749.rc1152832296@nixpkgs.nixlore.dev>
In-Reply-To: <223749.patch.a727a3d6769e@nixpkgs.nixlore.dev>
References: <223749@nixpkgs.nixlore.dev> <223749.patch.a727a3d6769e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223749#discussion_r1152832296
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/wgautomesh.nix b/nixos/modules/services/networking/wgautomesh.nix
> @@ -0,0 +1,140 @@
> [...]
> +          ''endpoint = "${peer.endpoint}"'';
> +      in ''
> +        [[peers]]
> +        pubkey = "${peer.publicKey}"
> +        address = "${peer.address}"
> +        ${endpointDef}
> +      '') cfg.peers;
> +    extraDefs = (if cfg.lanDiscovery then [ "lan_discovery = true" ] else [ ])

```suggestion
    extraDefs = (optional cfg.lanDiscovery "lan_discovery = true")
```

All these `if` can be simplified by `optional`.
