From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos/matrix-synapse: Allow passing extras, discover extras from config
Date: Mon, 20 Mar 2023 22:50:33 +0000
Message-ID: <221318.rc1142749166@nixpkgs.nixlore.dev>
In-Reply-To: <221318.rc1137422482@nixpkgs.nixlore.dev>
References: <221318@nixpkgs.nixlore.dev> <221318.rc1137422482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221318#discussion_r1142749166
X-GitHub-Login: mweinelt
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

This seems to require a nested lookup for certain listener resources, which makes this a bit annoying to discover. Would like to consider it out of scope for now.
