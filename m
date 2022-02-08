From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/matrix-synapse: migrate to rfc42 settings and formatter
Date: Tue, 08 Feb 2022 21:19:58 +0000
Message-ID: <158605.rc802067550@nixpkgs.nixlore.dev>
In-Reply-To: <158605.rc801744384@nixpkgs.nixlore.dev>
References: <158605@nixpkgs.nixlore.dev> <158605.rc801744384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158605#discussion_r802067550
X-GitHub-Login: piegamesde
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

On a second glance, `registerNewMatrixUser` has some more serious issues with making strong assumptions about the config. Maybe we should remove it again?
