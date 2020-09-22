From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/cri-o: add `networkDir` option
Date: Tue, 22 Sep 2020 21:11:16 +0000
Message-ID: <98086.rc493036085@nixpkgs.nixlore.dev>
In-Reply-To: <98086.patch.c0f0a27bc4ea@nixpkgs.nixlore.dev>
References: <98086@nixpkgs.nixlore.dev> <98086.patch.c0f0a27bc4ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98086#discussion_r493036085
X-GitHub-Login: zowoq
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

Does installing these need to be conditional so they won't be picked up or is setting `network_dir` sufficient?
