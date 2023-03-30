From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wgautomesh: init at 0.1.0
Date: Thu, 30 Mar 2023 07:09:54 +0000
Message-ID: <223749.rc1152824524@nixpkgs.nixlore.dev>
In-Reply-To: <223749.patch.a727a3d6769e@nixpkgs.nixlore.dev>
References: <223749@nixpkgs.nixlore.dev> <223749.patch.a727a3d6769e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223749#discussion_r1152824524
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/wgautomesh.nix b/nixos/modules/services/networking/wgautomesh.nix
> @@ -0,0 +1,140 @@
> [...]
> +      type = types.port;
> +      description = mdDoc "wgautomesh gossip port, this MUST be the same number on all nodes in the wgautomesh network";
> +      default = 1666;
> +    };
> +    enableGossipEncryption = mkOption {
> +      type = types.bool;
> +      default = true;
> +      description = mdDoc "Enable encryption of gossip traffic. If this is set, a common secret key must be copied at /var/lib/wgautomesh/gossip_secret on all nodes.";

`/var/lib/wgautomesh/gossip_secret` is used multiple times, what about assigning it to a variable or a module option?
