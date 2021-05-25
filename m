From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Conduit
Date: Tue, 25 May 2021 23:04:26 +0000
Message-ID: <124435.rc639265169@nixpkgs.nixlore.dev>
In-Reply-To: <124435@nixpkgs.nixlore.dev>
References: <124435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124435#discussion_r639265169
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/conduit.nix b/nixos/modules/services/misc/conduit.nix
> @@ -0,0 +1,118 @@
> [...]
> +        max_request_size = mkDefault 20000000;
> +        allow_registration = mkDefault false;
> +        allow_encryption = mkDefault false;
> +        allow_federation = mkDefault false;
> +        allow_jaeger = mkDefault false;
> +        trusted_servers = mkDefault [ "matrix.org" ];
> +        address = mkDefault "127.0.0.1";
> +      };

Use freeFormType on the settings option and define these option defaults there instead.

Example: https://github.com/NixOS/nixpkgs/blob/84f649f693575eed9dedd9f05fde2a32b9d1e325/nixos/modules/services/audio/botamusique.nix
