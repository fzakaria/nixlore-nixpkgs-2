From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] peroxide: init at 0.5.0
Date: Sun, 14 Aug 2022 03:08:40 +0000
Message-ID: <181013.rc945221780@nixpkgs.nixlore.dev>
In-Reply-To: <181013.patch.7fb4aae81f3a@nixpkgs.nixlore.dev>
References: <181013@nixpkgs.nixlore.dev> <181013.patch.7fb4aae81f3a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181013#discussion_r945221780
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/peroxide.nix b/nixos/modules/services/networking/peroxide.nix
> @@ -0,0 +1,134 @@
> [...]
> +
> +          If this option is disabled, then you must provide your own certificate
> +          and place it in the service's configuration directory for the peroxide service
> +          to start.
> +        '';
> +      };
> +
> +      organization = mkOption {

If the user changes this option and rebuilds their system what happens? Something entirely not reproducible.

This option has questionable value. I suggest we just set a hard coded value and if the user needs something different they are free to provide their own certificate.
