From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/matrix-conduit: add turnserver settings
Date: Sun, 20 Feb 2022 21:59:30 +0000
Message-ID: <160934.rc810690694@nixpkgs.nixlore.dev>
In-Reply-To: <160934.patch.ac5d8d345dbe@nixpkgs.nixlore.dev>
References: <160934@nixpkgs.nixlore.dev> <160934.patch.ac5d8d345dbe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160934#discussion_r810690694
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/matrix-conduit.nix b/nixos/modules/services/misc/matrix-conduit.nix
> @@ -95,6 +95,29 @@ in
> [...]
> +            global.turn_uris = mkOption {
> +              type = types.listOf types.str;
> +              example = [ "turn:your.turn.url?transport=udp" "turn:your.turn.url?transport=tcp" ];
> +              description = "`your.turn.url` has to match the REALM setting of your Coturn as well as `transport`.";
> +            };
> +            global.turn_secret = mkOption {
> +              type = types.str;
> +              description = "static-auth-secret of your turnserver.";

This will leak secrets into the nix store where they will be world-readable.
