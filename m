From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] postgresql: Remove dev dependencies from closure
Date: Sun, 03 Jul 2022 01:21:27 +0000
Message-ID: <179962.rc912416923@nixpkgs.nixlore.dev>
In-Reply-To: <179962.patch.8f215822a179@nixpkgs.nixlore.dev>
References: <179962@nixpkgs.nixlore.dev> <179962.patch.8f215822a179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179962#discussion_r912416923
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/default.nix b/pkgs/servers/sql/postgresql/default.nix
> @@ -100,9 +118,11 @@ let
>          moveToOutput "lib/libpgcommon*.a" "$out"
>          moveToOutput "lib/libpgport*.a" "$out"
>          moveToOutput "lib/libecpg*" "$out"
> +        moveToOutput "bin/pg_config" "$dev"
> +        moveToOutput "lib/pgxs/src/Makefile.global" "$dev"

Looks like more paths (e.g. `/lib/pgxs/src/makefiles/pgxs.mk`) need to be moved and `PGXS` entry in `pg_config` updated.
