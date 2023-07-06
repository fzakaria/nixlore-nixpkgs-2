From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] nixos/synapse: add support for workers, cleanup
Date: Thu, 06 Jul 2023 21:39:38 +0000
Message-ID: <241973.rc1254946726@nixpkgs.nixlore.dev>
In-Reply-To: <241973.patch.24f6a70abfa3@nixpkgs.nixlore.dev>
References: <241973@nixpkgs.nixlore.dev> <241973.patch.24f6a70abfa3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241973#discussion_r1254946726
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/synapse.nix b/nixos/modules/services/matrix/synapse.nix
> @@ -670,9 +685,64 @@ in {
> [...]
> +                Whether to enable matrix synapse workers.
> +
> +                ::: {.note}
> +                  Enabling this will add a replication listener to the default
> +                  value of `services.matrix-synapse.settings.listeners` and configure that
> +                  listener as `services.matrix-synapse.settings.instance_map.main`.
> +                  If you set either of those options, make sure to configure a replication
> +                  listener yourself.

Can we assert this?
