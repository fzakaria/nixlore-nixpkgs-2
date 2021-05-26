From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Conduit
Date: Wed, 26 May 2021 15:38:53 +0000
Message-ID: <124435.rc639855020@nixpkgs.nixlore.dev>
In-Reply-To: <124435.rc639838177@nixpkgs.nixlore.dev>
References: <124435@nixpkgs.nixlore.dev> <124435.rc639838177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124435#discussion_r639855020
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/matrix-conduit.nix b/nixos/modules/services/misc/matrix-conduit.nix
> @@ -0,0 +1,168 @@
> [...]
> +        '';
> +      };
> +    };
> +
> +
> +    config = mkIf cfg.enable {
> +      services.conduit.settings = {
> +        global.database_path = "/var/lib/matrix-conduit/conduit.db";

And since you cannot really give a dynamic user permissions to something outside of its defined directories I feel it would only be reasonable to set it `readOnly`, else we would require allocating static uid/gid.

Yep, that limits you somewhat in regard to what volume you can store your state on, but I think `DynamicUser` is a sensible choice made in lots of modules these days. The limitation with storing these directories on another volume should probably be carried upstream.
