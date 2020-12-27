From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP: matrix-registration: init 1.0.0.dev4
Date: Sun, 27 Dec 2020 12:48:33 +0000
Message-ID: <107654.rc549109494@nixpkgs.nixlore.dev>
In-Reply-To: <107654.patch.8d1983120d4a@nixpkgs.nixlore.dev>
References: <107654@nixpkgs.nixlore.dev> <107654.patch.8d1983120d4a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107654#discussion_r549109494
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/matrix-registration.nix b/nixos/modules/services/misc/matrix-registration.nix
> @@ -0,0 +1,218 @@
> [...]
> +            description = "The server_name";
> +            example = "example.tld";
> +            default = optionalString config.services.matrix-synapse.enable
> +              config.services.matrix-synapse.server_name;
> +          };
> +          registration_shared_secret = mkOption {
> +            type = types.str;
> +            description =

Please mention it is a bad idea to use this because secrets and the nix store. Recommend credentials file and possible provide an example to utilize this as well. Finally, please don't put a default value in - we don't want to make life easier/encourage people to store secrets in the nix store.
