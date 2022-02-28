From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/matrix-synapse: migrate to rfc42 settings and formatter
Date: Mon, 28 Feb 2022 20:13:31 +0000
Message-ID: <158605.rc816217523@nixpkgs.nixlore.dev>
In-Reply-To: <158605.rc815499990@nixpkgs.nixlore.dev>
References: <158605@nixpkgs.nixlore.dev> <158605.rc815499990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158605#discussion_r816217523
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/matrix-synapse.nix b/nixos/modules/services/matrix/matrix-synapse.nix
> @@ -0,0 +1,768 @@
> [...]
> +with lib;
> +
> +let
> +  cfg = config.services.matrix-synapse;
> +  format = pkgs.formats.yaml {};
> +
> +  # remove null values from the final configuration
> +  finalSettings = lib.converge (lib.filterAttrsRecursive (_: v: ! elem v [ null ])) cfg.settings;

Thanks, both points are valid.
