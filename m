From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] homepage-dashboard: init at 0.6.21
Date: Wed, 12 Jul 2023 17:59:51 +0000
Message-ID: <243094.rc1261544255@nixpkgs.nixlore.dev>
In-Reply-To: <243094.r1526930248@nixpkgs.nixlore.dev>
References: <243094@nixpkgs.nixlore.dev> <243094.r1526930248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243094#discussion_r1261544255
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/homepage/server.nix b/pkgs/servers/homepage/server.nix
> @@ -0,0 +1,43 @@
> [...]
> +
> +  npmDepsHash = "sha256-O6SQYx5vxscMsbWv0ynUYqdUkOp/nMtdvlZ/Mp95sBY=";
> +
> +  # Patch accepted upstream; this can be removed in next release.
> +  patches = [ ./config-dir.patch ];
> +
> +  postPatch = ''
> +    mkdir -p config

postPatch is not the correct phase for this. We we need this in configure or build phase? We should create the dir in the corresponding pre phase
