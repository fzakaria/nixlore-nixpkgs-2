From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos/matrix-synapse: Allow passing extras, discover extras from config
Date: Sat, 24 Jun 2023 10:43:30 +0000
Message-ID: <221318.rc1240702253@nixpkgs.nixlore.dev>
In-Reply-To: <221318.rc1240658480@nixpkgs.nixlore.dev>
References: <221318@nixpkgs.nixlore.dev> <221318.rc1240658480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221318#discussion_r1240702253
X-GitHub-Login: mweinelt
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

Done in the latest iteration, also updated the wrapper accordingly.
