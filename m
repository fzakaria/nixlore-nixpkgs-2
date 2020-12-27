From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP: matrix-registration: init 1.0.0.dev4
Date: Sun, 27 Dec 2020 12:57:36 +0000
Message-ID: <107654.rc549110419@nixpkgs.nixlore.dev>
In-Reply-To: <107654.patch.8d1983120d4a@nixpkgs.nixlore.dev>
References: <107654@nixpkgs.nixlore.dev> <107654.patch.8d1983120d4a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107654#discussion_r549110419
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/matrix-registration.nix b/nixos/modules/services/misc/matrix-registration.nix
> @@ -0,0 +1,218 @@
> [...]
> +        DynamicUser = true;
> +        PrivateTmp = true;
> +        WorkingDirectory =
> +          pkgs.matrix-registration; # necessary for the database migration scripts to be found
> +        StateDirectory = baseNameOf dataDir;
> +        UMask = 27;
> +
> +        LoadCredential = (if cfg.credentialsFile != null then "secrets:${cfg.credentialsFile}" else null);

`mkIf` instead?
