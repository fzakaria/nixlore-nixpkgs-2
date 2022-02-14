From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/matrix-synapse: migrate to rfc42 settings and formatter
Date: Mon, 14 Feb 2022 19:13:14 +0000
Message-ID: <158605.rc806160120@nixpkgs.nixlore.dev>
In-Reply-To: <158605.rc806138085@nixpkgs.nixlore.dev>
References: <158605@nixpkgs.nixlore.dev> <158605.rc806138085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158605#discussion_r806160120
X-GitHub-Login: mweinelt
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

I updated the port from 8008 because I saw `tls` defaulting to true. I'd be happy to update the default to `8008` with `tls` disabled, which should be the more prominent scenario with regards to reverse proxying anyway. Does that sound good to you?
