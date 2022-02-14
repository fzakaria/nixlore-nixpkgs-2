From: "D4ndellion" <D4ndellion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/matrix-synapse: migrate to rfc42 settings and formatter
Date: Mon, 14 Feb 2022 18:43:47 +0000
Message-ID: <158605.rc806138085@nixpkgs.nixlore.dev>
In-Reply-To: <158605.patch.f799a02bca5a@nixpkgs.nixlore.dev>
References: <158605@nixpkgs.nixlore.dev> <158605.patch.f799a02bca5a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158605#discussion_r806138085
X-GitHub-Login: D4ndellion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/matrix-synapse.nix b/nixos/modules/services/misc/matrix-synapse.nix
> @@ -176,548 +169,497 @@ in {
> [...]
> +                    description = ''
> +                      List of HTTP resources to serve on this listener.
>                      '';
>                    };
>                  };
>                });
> +              default = [ {
> +                port = 8448;

This is a port synapse has historically used for federation. It's a little confusing to default to it for client as well. Without extra steps, the server must be reachable over <servername>:8448 with tls. and it's a waste to use more ports, but it's something to think about.
