From: "KFearsoff" <KFearsoff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/grafana: refactor for RFC42
Date: Sat, 15 Oct 2022 17:49:44 +0000
Message-ID: <191768.rc996335647@nixpkgs.nixlore.dev>
In-Reply-To: <191768.rc996175991@nixpkgs.nixlore.dev>
References: <191768@nixpkgs.nixlore.dev> <191768.rc996175991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191768#discussion_r996335647
X-GitHub-Login: KFearsoff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/grafana.nix b/nixos/modules/services/monitoring/grafana.nix
> @@ -119,126 +76,57 @@ let
> [...]
> -          description = lib.mdDoc "Path grafana will watch for dashboards.";
> -        };
> -        foldersFromFilesStructure = mkOption {
> -          type = types.bool;
> -          default = false;
> -          description = lib.mdDoc "Use folder names from filesystem to create folders in Grafana.";
> -        };
> +      options.path = mkOption {

Nope. It's `options.path`. Dashboard provisioning file has a map named `options` that contains a field `path`, this is what we're declaring here. `options` is not a part of Nix syntax in this context.
