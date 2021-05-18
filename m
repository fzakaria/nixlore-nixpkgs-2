From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] sozu: 0.11.56 -> 0.12.0, nixos/sozu: init
Date: Tue, 18 May 2021 02:50:39 +0000
Message-ID: <120010.rc634001799@nixpkgs.nixlore.dev>
In-Reply-To: <120010.patch.6e5fe142fb5b@nixpkgs.nixlore.dev>
References: <120010@nixpkgs.nixlore.dev> <120010.patch.6e5fe142fb5b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120010#discussion_r634001799
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/sozu.nix b/nixos/modules/services/networking/sozu.nix
> @@ -0,0 +1,479 @@
> [...]
> +            #cipher_list = "ECDHE-ECDSA-AES256-GCM-SHA384:ECDHE-RSA-AES256-GCM-SHA384:ECDHE-ECDSA-CHACHA20-POLY1305:ECDHE-RSA-CHACHA20-POLY1305:ECDHE-ECDSA-AES128-GCM-SHA256:ECDHE-RSA-AES128-GCM-SHA256:ECDHE-ECDSA-AES256-SHA384:ECDHE-RSA-AES256-SHA384:ECDHE-ECDSA-AES128-SHA256:ECDHE-RSA-AES128-SHA256";
> +
> +            # Option specific to rustls based HTTPS listeners
> +            rustls_cipher_list = [ "TLS13_CHACHA20_POLY1305_SHA256" ];
> +          }
> +        ];
> +
> +        applications = {

I'm not really sure about this, especially since I've never used `sozu`, but I feel like there might be value in creating a NixOS option for `applications`. Maybe you benefit from some automatic certificate integration with our `security.acme` module, maybe it makes it easier to provide examples... I'm not sure yet. I'll give this some more thought.

Having a single `settings` option might feel a bit overwhelming to do entirely in `nix` instead of `toml` for some people, if they're coming from a non NixOS distro as an existing `sozu` user.
