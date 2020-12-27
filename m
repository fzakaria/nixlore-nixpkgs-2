From: "zeratax" <zeratax@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP: matrix-registration: init 1.0.0.dev4
Date: Sun, 27 Dec 2020 13:14:11 +0000
Message-ID: <107654.rc549111999@nixpkgs.nixlore.dev>
In-Reply-To: <107654.rc549109494@nixpkgs.nixlore.dev>
References: <107654@nixpkgs.nixlore.dev> <107654.rc549109494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107654#discussion_r549111999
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

right makes sense, will change that.
My initial thought was just since afaik this secret ends up in the nix store eitherway, since matrix-synapse doesn't have any other mechanism to set it, it doesn't really matter.
