From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Conduit
Date: Tue, 25 May 2021 23:19:16 +0000
Message-ID: <124435.rc639270359@nixpkgs.nixlore.dev>
In-Reply-To: <124435.r668441885@nixpkgs.nixlore.dev>
References: <124435@nixpkgs.nixlore.dev> <124435.r668441885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124435#discussion_r639270359
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/conduit.nix b/nixos/modules/services/misc/conduit.nix
> @@ -0,0 +1,118 @@
> [...]
> +      };
> +    };
> +
> +
> +    config = mkIf cfg.enable {
> +      services.conduit.settings = {
> +        database_path = "/var/lib/conduit/conduit.db";
> +        port = mkDefault 6167;

An `openFirewall` option like in other modules (sshd for example) would be really nice to have. (Maybe look at what synapse does first for a better reference)
