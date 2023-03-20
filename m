From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos/matrix-synapse: Allow passing extras, discover extras from config
Date: Mon, 20 Mar 2023 22:23:51 +0000
Message-ID: <221318.rc1142733245@nixpkgs.nixlore.dev>
In-Reply-To: <221318.rc1137194285@nixpkgs.nixlore.dev>
References: <221318@nixpkgs.nixlore.dev> <221318.rc1137194285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221318#discussion_r1142733245
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/synapse.nix b/nixos/modules/services/matrix/synapse.nix
> @@ -158,12 +174,33 @@ in {
> [...]
> +          "systemd"
> +        ];
> +        example = literalExpression ''
> +          [
> +            # Provide statistics about caching memory consumption
> +            "cache-memory"
> +          ]
> +        '';

Ideally something upstream maintains, but they only have the comments in the [`pyproject.toml`](https://github.com/matrix-org/synapse/blob/a5fb382a29991c8eafcb8c54cdd8c7aab260c237/pyproject.toml#L249-L273) and then some hints sprinkled across the manual.

We could add all of them with comments to the example section, but that would imply module maintenance, when they change.
