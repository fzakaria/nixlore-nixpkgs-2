From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos/matrix-synapse: Allow passing extras, discover extras from config
Date: Sat, 24 Jun 2023 09:25:43 +0000
Message-ID: <221318.rc1240658480@nixpkgs.nixlore.dev>
In-Reply-To: <221318.patch.d2facca5c0c7@nixpkgs.nixlore.dev>
References: <221318@nixpkgs.nixlore.dev> <221318.patch.d2facca5c0c7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221318#discussion_r1240658480
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/synapse.nix b/nixos/modules/services/matrix/synapse.nix
> @@ -50,6 +45,29 @@ let
> [...]
> +    ++ lib.optional (cfg.settings ? sentry) "sentry"
> +    ++ lib.optional (cfg.settings ? user_directory) "user-search"
> +    ++ lib.optional (cfg.settings.url_preview_enabled) "url-preview"
> +    ++ lib.optional (cfg.settings.database.name == "psycopg2") "postgres";
> +
> +  wrapped = pkgs.matrix-synapse.override {
> +    matrix-synapse-unwrapped = cfg.package;
> +    extras = wantedExtras;

Considering that PYTHONPATH is dropped now, the plugins must be added here as well, correct?
