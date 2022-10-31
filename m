From: "CyborgPotato" <CyborgPotato@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neuron: 7.5 -> 8.2.1
Date: Mon, 31 Oct 2022 14:08:08 +0000
Message-ID: <198093.rc1009461757@nixpkgs.nixlore.dev>
In-Reply-To: <198093.rc1009278581@nixpkgs.nixlore.dev>
References: <198093@nixpkgs.nixlore.dev> <198093.rc1009278581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198093#discussion_r1009461757
X-GitHub-Login: CyborgPotato
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/neuron/default.nix b/pkgs/applications/science/biology/neuron/default.nix
> @@ -1,77 +1,109 @@
> [...]
> +    python3.pkgs.matplotlib
> +  ]) ++ (with lib;
> +    optional useiv ([])
> +    ++ optional core ([
> +      perl
> +      gsl
> +    ])
> +    ++ optional gpu ([])

You're right, I'd forgotten to remove the GPU option, as that is still being implemented in my local derivation. Will be fixed in the squashed version, thank you.
