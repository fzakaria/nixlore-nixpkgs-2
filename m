From: "D4ndellion" <D4ndellion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos/matrix-synapse: Allow passing extras, discover extras from config
Date: Wed, 15 Mar 2023 16:40:38 +0000
Message-ID: <221318.rc1137422482@nixpkgs.nixlore.dev>
In-Reply-To: <221318.patch.d2facca5c0c7@nixpkgs.nixlore.dev>
References: <221318@nixpkgs.nixlore.dev> <221318.patch.d2facca5c0c7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221318#discussion_r1137422482
X-GitHub-Login: D4ndellion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/synapse.nix b/nixos/modules/services/matrix/synapse.nix
> @@ -158,12 +174,33 @@ in {
> [...]
> +          "user-search"
> +          # Provide the JournalHandler for the default log_config
> +          "systemd"
> +        ];
> +        example = literalExpression ''
> +          [
> +            # Provide statistics about caching memory consumption
> +            "cache-memory"

If this is what populates the prometheus cache metrics I would argue this should be installed by default as well. Seeing cache misses and tuning the cache factors are one of the most important things to look at when tuning a synapse install. 

Certain endpoints can just burn cpu with no information as to why, other than seeing these misses
