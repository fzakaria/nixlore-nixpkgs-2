From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/overseerr: init at 1.32.5
Date: Wed, 29 Nov 2023 23:16:09 +0000
Message-ID: <232915.rc1409979218@nixpkgs.nixlore.dev>
In-Reply-To: <232915.patch.a26f1ceb013d@nixpkgs.nixlore.dev>
References: <232915@nixpkgs.nixlore.dev> <232915.patch.a26f1ceb013d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232915#discussion_r1409979218
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/overseerr/default.nix b/pkgs/servers/overseerr/default.nix
> @@ -0,0 +1,91 @@
> [...]
> +, fetchYarnDeps
> +, python3
> +, pkg-config
> +, glib
> +}:
> +
> +let
> +  pin = lib.importJSON ./pin.json;

Wouldn't this result in import from derivation? Maybe it's better to have the update script generate a nix file containing an attrset, and do this with `pin = import ./pin.nix`?
