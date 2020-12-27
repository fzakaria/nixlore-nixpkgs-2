From: "zeratax" <zeratax@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP: matrix-registration: init 1.0.0.dev4
Date: Sun, 27 Dec 2020 14:31:29 +0000
Message-ID: <107654.rc549120094@nixpkgs.nixlore.dev>
In-Reply-To: <107654.rc549109494@nixpkgs.nixlore.dev>
References: <107654@nixpkgs.nixlore.dev> <107654.rc549109494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107654#discussion_r549120094
X-GitHub-Login: zeratax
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

no that's correct. but this secret needs to also be set for synapse.
they need to be the same for them to communicate.
https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/misc/matrix-synapse.nix#L489

so if you use this and synapse on the same machine it will end up in your nix store, since synapse (afaik) doesn't implement any mechanism to supply this secret securely.
