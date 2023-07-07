From: "999eagle" <999eagle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/matrix-synapse: Upstream basic worker support from `dali99/nixos-matrix-modules`
Date: Fri, 07 Jul 2023 09:01:28 +0000
Message-ID: <242026.rc1255501849@nixpkgs.nixlore.dev>
In-Reply-To: <242026.patch.ca8f54487f6d@nixpkgs.nixlore.dev>
References: <242026@nixpkgs.nixlore.dev> <242026.patch.ca8f54487f6d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242026#discussion_r1255501849
X-GitHub-Login: 999eagle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/synapse/workers.nix b/nixos/modules/services/matrix/synapse/workers.nix
> @@ -0,0 +1,198 @@
> [...]
> +                  "federation"
> +                  "keys"
> +                  "media"
> +                  "metrics"
> +                  "openid"
> +                  "replication"
> +                  "static"
> +                  "webclient" # TODO: wtf?

The `"health"` resource (see https://matrix-org.github.io/synapse/latest/usage/configuration/config_documentation.html#listeners) is missing. It's very useful for workers like a federation sender which don't have any other resources configured.
Also I'm not sure where the `"webclient"` resource is from as that doesn't seem to be documented upstream.
