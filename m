From: "mitchmindtree" <mitchmindtree@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/nextcloud: Add option for using object storage as primary storage
Date: Sat, 02 Oct 2021 03:27:36 +0000
Message-ID: <139604.rc720618669@nixpkgs.nixlore.dev>
In-Reply-To: <139604.rc720168051@nixpkgs.nixlore.dev>
References: <139604@nixpkgs.nixlore.dev> <139604.rc720168051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139604#discussion_r720618669
X-GitHub-Login: mitchmindtree
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
> @@ -304,6 +304,113 @@ in {
> [...]
> +            type = types.nullOr types.port;
> +            default = null;
> +            description = ''
> +              Required for some non-Amazon implementations.
> +            '';
> +          };
> +          useSsl = mkOption {
> +            type = types.nullOr types.bool;

The difference between `null` and us deciding on a default value is that in the case the value is `null`, we don't add a `use_ssl` line to the config at all and in turn fall back to whatever Nextcloud's default happens to be.

That said I understand if you'd prefer we try to encourage the use of SSL - I'm happy to change the default to `true`.
