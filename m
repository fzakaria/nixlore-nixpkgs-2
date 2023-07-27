From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/atuin: fix `database.createLocally`, harden systemd unit
Date: Thu, 27 Jul 2023 19:15:12 +0000
Message-ID: <245605.rc1276723757@nixpkgs.nixlore.dev>
In-Reply-To: <245605.rc1276692381@nixpkgs.nixlore.dev>
References: <245605@nixpkgs.nixlore.dev> <245605.rc1276692381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245605#discussion_r1276723757
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/atuin.nix b/nixos/modules/services/misc/atuin.nix
> @@ -50,16 +48,28 @@ in
> [...]
>  
>    config = mkIf cfg.enable {
> -
> -    # enable postgres to host atuin db
> -    services.postgresql = {
> +    assertions = [
> +      {
> +        assertion = !config.services.postgresql.enable -> !cfg.database.createLocally;

Good observation! I'll change it right away!
