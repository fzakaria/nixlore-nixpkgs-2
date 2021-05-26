From: "pstn" <pstn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Conduit
Date: Wed, 26 May 2021 11:14:00 +0000
Message-ID: <124435.rc639627090@nixpkgs.nixlore.dev>
In-Reply-To: <124435.rc639267723@nixpkgs.nixlore.dev>
References: <124435@nixpkgs.nixlore.dev> <124435.rc639267723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124435#discussion_r639627090
X-GitHub-Login: pstn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/conduit.nix b/nixos/modules/services/misc/conduit.nix
> @@ -0,0 +1,118 @@
> [...]
> +
> +
> +    config = mkIf cfg.enable {
> +      services.conduit.settings = {
> +        database_path = "/var/lib/conduit/conduit.db";
> +        port = mkDefault 6167;
> +        max_request_size = mkDefault 20000000;
> +        allow_registration = mkDefault false;

I added the defaults. It was planned mostly as  a documentation feature which it now actually is.
The notable exception is `database_path` which should not be edited by the user because that conflicts with the systemd dynamic user state dir settings.
