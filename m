From: "CyborgPotato" <CyborgPotato@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neuron: 7.5 -> 8.2.1
Date: Sat, 24 Dec 2022 04:21:58 +0000
Message-ID: <198093.rc1056727701@nixpkgs.nixlore.dev>
In-Reply-To: <198093.rc1056713884@nixpkgs.nixlore.dev>
References: <198093@nixpkgs.nixlore.dev> <198093.rc1056713884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198093#discussion_r1056727701
X-GitHub-Login: CyborgPotato
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/neuron/default.nix b/pkgs/applications/science/biology/neuron/default.nix
> @@ -1,94 +1,108 @@
> [...]
> -  patches = (lib.optionals (stdenv.isDarwin) [ ./neuron-carbon-disable.patch ]);
> +  buildInputs = lib.optional useIv [
> +    xorg.libX11
> +    xorg.libX11.dev
> +    xorg.libXcomposite
> +    xorg.libXcomposite.dev
> +    xorg.libXext
> +    xorg.libXext.dev

I have minimized the reqs, Xcomposite and Xext require dev, X11 doesn't. Regular Xcomposite and Xext can be removed safely and have in the latest commit
