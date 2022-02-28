From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] logrotate: update to freeform
Date: Mon, 28 Feb 2022 03:25:46 +0000
Message-ID: <162063.rc815556923@nixpkgs.nixlore.dev>
In-Reply-To: <162063.patch.829c611b489f@nixpkgs.nixlore.dev>
References: <162063@nixpkgs.nixlore.dev> <162063.patch.829c611b489f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162063#discussion_r815556923
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/logging/logrotate.nix b/nixos/modules/services/logging/logrotate.nix
> @@ -130,26 +171,46 @@ in
> [...]
>        extraConfig = mkOption {
> -        default = "";
> -        type = types.lines;
> +        type = with types; nullOr lines;
> +        default = null;
> +        description = ''
> +          Extra lines prepended to logrotate configuration file.
> +          Deprecated, use settings instead.

For a prettier rendering, you may use: `<xref linkend="opt-services.logrotate.settings"/>`
