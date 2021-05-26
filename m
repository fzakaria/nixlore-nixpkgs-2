From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Conduit
Date: Wed, 26 May 2021 15:27:32 +0000
Message-ID: <124435.rc639838177@nixpkgs.nixlore.dev>
In-Reply-To: <124435.patch.2aeea08ccb44@nixpkgs.nixlore.dev>
References: <124435@nixpkgs.nixlore.dev> <124435.patch.2aeea08ccb44@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124435#discussion_r639838177
X-GitHub-Login: andir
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

Can we set it as default above instead? This would also allow adding the `description` to the place where it makes most sense instead of burring the warning (why are we warning? What are the perquisites for setting it?) in the generic settings description.
