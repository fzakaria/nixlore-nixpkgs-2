From: "saschagrunert" <saschagrunert@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/cri-o: add `networkDir` option
Date: Wed, 23 Sep 2020 06:33:48 +0000
Message-ID: <98086.rc493229379@nixpkgs.nixlore.dev>
In-Reply-To: <98086.rc493036085@nixpkgs.nixlore.dev>
References: <98086@nixpkgs.nixlore.dev> <98086.rc493036085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98086#discussion_r493229379
X-GitHub-Login: saschagrunert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/cri-o.nix b/nixos/modules/virtualisation/cri-o.nix
> @@ -80,60 +85,65 @@ in
> [...]
> +          Restart = "on-abnormal";
> +        };
>        };
> -    };
> -  };
> +    })
> +
> +    (mkIf (cfg.enable && cfg.networkDir == null) {

My idea was to install them only if the network dir is default. Usually if users want to specify their own network dir then this will happen on purpose that they use a custom setup method like:
1. Start CRI-O with a custom network dir which does not contain any network
2. Use a CNI bootstrap container like flannel which creates the config
3. CRI-O picks-up the config from the network dir and uses it to create sandboxes from it.

We probably want to add the 99-loopback.conf in any case… :thinking: I'll change that.
