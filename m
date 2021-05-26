From: "pstn" <pstn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Conduit
Date: Wed, 26 May 2021 08:39:49 +0000
Message-ID: <124435.rc639520044@nixpkgs.nixlore.dev>
In-Reply-To: <124435.rc639270359@nixpkgs.nixlore.dev>
References: <124435@nixpkgs.nixlore.dev> <124435.rc639270359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124435#discussion_r639520044
X-GitHub-Login: pstn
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

I'm not sure whether I'd want that. That would suggest that it is a good idea to open that port to the public in many cases while in nearly all cases except a trusted network or containers, you'd want to have a tls terminator talking to conduit via localhost. So this is not like synapse, because synapse has the option to listen via tls, conduit does not.
