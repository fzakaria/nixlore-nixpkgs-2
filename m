From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsMusl.postgresql: fix build
Date: Sat, 16 Mar 2024 15:32:33 +0000
Message-ID: <228349.rc1527189954@nixpkgs.nixlore.dev>
In-Reply-To: <228349.rc1527173982@nixpkgs.nixlore.dev>
References: <228349@nixpkgs.nixlore.dev> <228349.rc1527173982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228349#discussion_r1527189954
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/default.nix b/pkgs/servers/sql/postgresql/default.nix
> @@ -103,6 +103,24 @@ let
> [...]
> +        url = "https://git.alpinelinux.org/aports/plain/main/postgresql14/disable-test-collate.icu.utf8.patch?id=56999e6d0265ceff5c5239f85fdd33e146f06cb7";
> +        hash = "sha256-pnl+wM3/IUyq5iJzk+h278MDA9R0GQXQX8d4wJcB2z4=";
> +      })
> +      (fetchpatch {
> +        url = "https://git.alpinelinux.org/aports/plain/main/postgresql14/icu-collations-hack.patch?id=56999e6d0265ceff5c5239f85fdd33e146f06cb7";
> +        hash = "sha256-Yb6lMBDqeVP/BLMyIr5rmR6OkaVzo68cV/+cL2LOe/M=";
> +      })
> +

Thanks for confirming! I added a commit remove it in https://github.com/NixOS/nixpkgs/pull/293996.
