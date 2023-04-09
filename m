From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nginx: adding advanced logs configuration
Date: Sun, 09 Apr 2023 17:27:10 +0000
Message-ID: <224654.rc1161317114@nixpkgs.nixlore.dev>
In-Reply-To: <224654.rc1161311432@nixpkgs.nixlore.dev>
References: <224654@nixpkgs.nixlore.dev> <224654.rc1161311432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224654#discussion_r1161317114
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/nginx/vhost-options.nix b/nixos/modules/services/web-servers/nginx/vhost-options.nix
> @@ -313,6 +313,51 @@ with lib;
> [...]
> +      type = with types; listOf (submodule { options = {
> +        file = mkOption { type = types.nullOr types.path; default = null; description = lib.mdDoc "Set the file for a log write"; };
> +        format = mkOption { type = str; default = "combined"; description = lib.mdDoc "Set the format for a log write"; };
> +        buffer = mkOption { type = types.nullOr types.str; default = null; description = lib.mdDoc "Set the buffer size for a log write"; };
> +        gzip = mkOption { type = types.nullOr types.int; default = null; description = lib.mdDoc "Set the compression level for a log write"; };
> +        flush = mkOption { type = types.nullOr types.str; default = null; description = lib.mdDoc "Set the flush time for a log write"; };
> +        off = mkOption { type = bool; default = false; description = lib.mdDoc "Cancels all access_log directives on the current level"; };
> +      }; });

Fixed.
