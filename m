From: "sumnerevans" <sumnerevans@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/matrix-synapse: migrate to rfc42 settings and formatter
Date: Tue, 08 Feb 2022 16:54:45 +0000
Message-ID: <158605.rc801851977@nixpkgs.nixlore.dev>
In-Reply-To: <158605.rc801744384@nixpkgs.nixlore.dev>
References: <158605@nixpkgs.nixlore.dev> <158605.rc801744384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158605#discussion_r801851977
X-GitHub-Login: sumnerevans
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/matrix-synapse.nix b/nixos/modules/services/misc/matrix-synapse.nix
> @@ -176,548 +159,500 @@ in {
> [...]
> +                    type = types.port;
> +                    example = 8448;
> +                    description = ''
> +                      The port to listen for HTTP(S) requests on.
> +                    '';
> +                  };
> +
> +                  bind_addresses = mkOption {

Is there a reason we can't just add some assertion to ensure that it isn't empty?
