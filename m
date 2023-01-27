From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Postgrest Service
Date: Fri, 27 Jan 2023 22:54:42 +0000
Message-ID: <191201.rc1089526049@nixpkgs.nixlore.dev>
In-Reply-To: <191201.patch.d5bcbfe7149d@nixpkgs.nixlore.dev>
References: <191201@nixpkgs.nixlore.dev> <191201.patch.d5bcbfe7149d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191201#discussion_r1089526049
X-GitHub-Login: SuperSandro2000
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

NixOS heavily prefers socket paths so the example should contain that, too if possible.
