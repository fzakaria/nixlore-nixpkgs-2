From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos/matrix-synapse: Allow passing extras, discover extras from config
Date: Fri, 24 Mar 2023 22:36:15 +0000
Message-ID: <221318.rc1148119711@nixpkgs.nixlore.dev>
In-Reply-To: <221318.rc1137194285@nixpkgs.nixlore.dev>
References: <221318@nixpkgs.nixlore.dev> <221318.rc1137194285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221318#discussion_r1148119711
X-GitHub-Login: Ma27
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

Considering that the example was updated I guess we can resolve this part. Personally I think that we should just do this extra-effort, at least I can't think of a way to retrieve this information at eval-time without making the manual depend on `pkgs.matrix-synapse` (and perhaps even ifd) and that's actually a useful piece of information, so that's fine for me.
