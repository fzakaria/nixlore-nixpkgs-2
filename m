From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Lemmy module with database
Date: Fri, 01 Oct 2021 10:56:21 +0000
Message-ID: <139174.rc720149921@nixpkgs.nixlore.dev>
In-Reply-To: <139174.patch.39757fe7cc23@nixpkgs.nixlore.dev>
References: <139174@nixpkgs.nixlore.dev> <139174.patch.39757fe7cc23@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139174#discussion_r720149921
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/lemmy.nix b/nixos/modules/services/web-apps/lemmy.nix
> @@ -0,0 +1,176 @@
> [...]
> +      documentation = [
> +        "https://join-lemmy.org/docs/en/administration/from_scratch.html"
> +        "https://join-lemmy.org/docs"
> +      ];
> +
> +      wantedBy = [ "multi-user.target" ];
> +
> +      after = if cfg.initialisePostgres then [ "lemmy-postgresql.service" ] else [ ];

Please use `optional`/`optionals` instead of `if`.
