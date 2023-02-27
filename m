From: "ckiee" <ckiee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] {matrix-synapse-tools.matrix-synapse-diskspace-janitor,nixos/matrix-synapse-diskspace-janitor}: init
Date: Mon, 27 Feb 2023 21:25:26 +0000
Message-ID: <218145.rc1119328463@nixpkgs.nixlore.dev>
In-Reply-To: <218145.rc1118988655@nixpkgs.nixlore.dev>
References: <218145@nixpkgs.nixlore.dev> <218145.rc1118988655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218145#discussion_r1119328463
X-GitHub-Login: ckiee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/synapse-diskspace-janitor.nix b/nixos/modules/services/matrix/synapse-diskspace-janitor.nix
> @@ -0,0 +1,110 @@
> [...]
> +      description = "Matrix Synapse Disk Space Janitor";
> +      documentation = [ "https://git.cyberia.club/cyberia/matrix-synapse-diskspace-janitor" ];
> +      wantedBy = [ "multi-user.target" ];
> +      after = [ "network.target" ];
> +      script = ''
> +        ${lib.optionalString (cfg.adminTokenFile != null) ''
> +          # Environment variables override the config file.
> +          export JANITOR_MATRIXADMINTOKEN=$(cat "''${CREDENTIALS_DIRECTORY}/admin-token-file")

Will do next iterating-over-our-PRs iteration.
