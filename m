From: "CyborgPotato" <CyborgPotato@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neuron: 7.5 -> 8.2.1
Date: Tue, 21 Feb 2023 18:57:03 +0000
Message-ID: <198093.rc1113458675@nixpkgs.nixlore.dev>
In-Reply-To: <198093.rc1110445073@nixpkgs.nixlore.dev>
References: <198093@nixpkgs.nixlore.dev> <198093.rc1110445073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198093#discussion_r1113458675
X-GitHub-Login: CyborgPotato
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/neuron/default.nix b/pkgs/applications/science/biology/neuron/default.nix
> @@ -1,94 +1,104 @@
> [...]
> +    flex
> +    git
> +  ] ++ lib.optional useCore [ perl gsl ]
> +  ++ lib.optional stdenv.isDarwin [ xcbuild ];
>  
> -  patches = (lib.optionals (stdenv.isDarwin) [ ./neuron-carbon-disable.patch ]);
> +  buildInputs = lib.optional useIv [
> +    xorg.libX11

Curious that that comes in and out of being needed, I have since fixed this issue @SuperSandro2000 with:

`xorg.libX11.dev` instead of `xorg.libX11`. Built on my Mac and Linux machine, hopefully borg confirms
