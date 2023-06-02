From: "szlend" <szlend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libpq: init at 16.1
Date: Fri, 02 Jun 2023 06:27:47 +0000
Message-ID: <234470.rc1213974655@nixpkgs.nixlore.dev>
In-Reply-To: <234470.patch.0410194b4d5d@nixpkgs.nixlore.dev>
References: <234470@nixpkgs.nixlore.dev> <234470.patch.0410194b4d5d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234470#discussion_r1213974655
X-GitHub-Login: szlend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -26027,6 +26027,8 @@ with pkgs;
>  
>    timescaledb-tune = callPackage ../development/tools/database/timescaledb-tune { };
>  
> +  libpq = callPackage ../servers/sql/postgresql/libpq.nix { postgresql = postgresql_15; };

This should always point to the latest release of postgresql. Maybe leave a comment? Or maybe we need a `postgresql_latest` alias?

I think we either need a `postgresql_latest` alias, or collaboration with existing postgresql maintainers to make sure this is always pointing to the latest version.
