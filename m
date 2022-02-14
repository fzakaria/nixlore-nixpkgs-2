From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/matrix-synapse: migrate to rfc42 settings and formatter
Date: Mon, 14 Feb 2022 19:33:52 +0000
Message-ID: <158605.rc806174798@nixpkgs.nixlore.dev>
In-Reply-To: <158605.rc806128919@nixpkgs.nixlore.dev>
References: <158605@nixpkgs.nixlore.dev> <158605.rc806128919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158605#discussion_r806174798
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/matrix-synapse.nix b/nixos/modules/services/misc/matrix-synapse.nix
> @@ -176,548 +169,497 @@ in {
> [...]
> +                };
> +              });
> +              default = [ {
> +                server_name = "matrix.org";
> +                verify_keys = {
> +                  "ed25519:auto" = "Noi6WqcDj0QmPxCNQqgezwTlBKrfqehY1u2FyWP9uYw";
> +                };
> +              } ];

This is the message you're talking about, and I think it's might fine to leave this as is. People need to make up their mind who to trust in this world. Adding `nixos.org` wouldn't add much value, given who manages it.

```
synapse_homeserver[928180]: This server is configured to use 'matrix.org' as its trusted key server via the
synapse_homeserver[928180]: 'trusted_key_servers' config option. 'matrix.org' is a good choice for a key
synapse_homeserver[928180]: server since it is long-lived, stable and trusted. However, some admins may
synapse_homeserver[928180]: wish to use another server for this purpose.
synapse_homeserver[928180]: To suppress this warning and continue using 'matrix.org', admins should set
synapse_homeserver[928180]: 'suppress_key_server_warning' to 'true' in homeserver.yaml.
synapse_homeserver[928180]: --------------------------------------------------------------------------------
````

Also this message appeared in the previous setup as well. If someone wants to fix this up they should have a good rationale about where to set our default trust anchors.
