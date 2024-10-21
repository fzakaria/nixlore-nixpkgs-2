From: "shivaraj-bh" <shivaraj-bh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Postgrest Service
Date: Mon, 21 Oct 2024 05:06:17 +0000
Message-ID: <191201.rc1808108445@nixpkgs.nixlore.dev>
In-Reply-To: <191201.rc1089526049@nixpkgs.nixlore.dev>
References: <191201@nixpkgs.nixlore.dev> <191201.rc1089526049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191201#discussion_r1808108445
X-GitHub-Login: shivaraj-bh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/postgrest.nix b/nixos/modules/services/networking/postgrest.nix
> @@ -0,0 +1,114 @@
> [...]
> +in {
> +  options.services.postgrest = {
> +    enable = lib.mkEnableOption (mdDoc "postgrest");
> +
> +    dbURI = mkOption {
> +      type = types.nullOr types.str;
> +      default = null;
> +      example = "postgres://username:password@localhost:5432/books";

It is possible, the socket dir path must be `%2F` separated instead of `/`. I recently did this in https://github.com/juspay/todo-app/blob/76b5a56c7811b79ff6556be1c8cd79b62f12432b/nix/services/postgrest.nix#L21-L24
