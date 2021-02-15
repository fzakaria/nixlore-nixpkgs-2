From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/postgresql: enable sandbox mode
Date: Mon, 15 Feb 2021 16:51:18 +0000
Message-ID: <113100.rc576321178@nixpkgs.nixlore.dev>
In-Reply-To: <113100.patch.60f74de96f3d@nixpkgs.nixlore.dev>
References: <113100@nixpkgs.nixlore.dev> <113100.patch.60f74de96f3d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113100#discussion_r576321178
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/postgresql.nix b/nixos/modules/services/databases/postgresql.nix
> @@ -392,8 +389,39 @@ in
> [...]
> +            # Capabilities
> +            CapabilityBoundingSet = "";
> +            # Security
> +            NoNewPrivileges = true;
> +            # Sandboxing
> +            ProtectSystem = "strict";
> +            ProtectHome = true;
> +            PrivateTmp = false; # Fixme, nixos/tests/postgresql-wal-receiver uses the /tmp directory for test.

If that's the case, we should fix the test and not the other way around. One of the reasons why we've switched to `/run/postgresql` is because it makes sandboxing more difficult as outlined in #57677.
