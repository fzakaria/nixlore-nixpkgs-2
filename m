From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/grafana: Remove duplicate plugins and add service script error handling
Date: Sun, 06 Jun 2021 07:23:01 +0000
Message-ID: <125703.rc646088361@nixpkgs.nixlore.dev>
In-Reply-To: <125703.patch.1fb13f42e727@nixpkgs.nixlore.dev>
References: <125703@nixpkgs.nixlore.dev> <125703.patch.1fb13f42e727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125703#discussion_r646088361
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/grafana.nix b/nixos/modules/services/monitoring/grafana.nix
> @@ -635,20 +637,28 @@ in {
> [...]
>        } // mapAttrs' (n: v: nameValuePair "GF_${n}" (toString v)) envOptions;
>        script = ''
> +        set -o errexit -o pipefail -o nounset -o errtrace
> +        shopt -s inherit_errexit
> +
>          ${optionalString (cfg.auth.google.clientSecretFile != null) ''
> -          export GF_AUTH_GOOGLE_CLIENT_SECRET="$(cat ${escapeShellArg cfg.auth.google.clientSecretFile})"
> +          GF_AUTH_GOOGLE_CLIENT_SECRET="$(<${escapeShellArg cfg.auth.google.clientSecretFile})"

Just a question. The idea here is to propagate an error linked to a missing file?
What was happening before in case of a missing file and what would happen now?
