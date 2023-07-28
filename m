From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/atuin: fix `database.createLocally`, harden systemd unit
Date: Fri, 28 Jul 2023 04:12:54 +0000
Message-ID: <245605.rc1277070770@nixpkgs.nixlore.dev>
In-Reply-To: <245605.patch.670535873d1f@nixpkgs.nixlore.dev>
References: <245605@nixpkgs.nixlore.dev> <245605.patch.670535873d1f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245605#discussion_r1277070770
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/atuin.nix b/nixos/modules/services/misc/atuin.nix
> @@ -64,7 +64,7 @@ in
>    config = mkIf cfg.enable {
>      assertions = [
>        {
> -        assertion = !config.services.postgresql.enable -> !cfg.database.createLocally;
> +        assertion = cfg.database.createLocally -> config.services.postgresql.enable;

This fixup should be in the other commit.
