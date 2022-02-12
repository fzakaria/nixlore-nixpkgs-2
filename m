From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kanidm: init at 1.1.0-alpha.8, add module
Date: Sat, 12 Feb 2022 16:12:56 +0000
Message-ID: <143134.rc805176841@nixpkgs.nixlore.dev>
In-Reply-To: <143134.rc803133881@nixpkgs.nixlore.dev>
References: <143134@nixpkgs.nixlore.dev> <143134.rc803133881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143134#discussion_r805176841
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/kanidm.nix b/nixos/modules/services/security/kanidm.nix
> @@ -0,0 +1,335 @@
> [...]
> +            type = lib.types.str;
> +          };
> +          ldapbindaddress = lib.mkOption {
> +            description = ''
> +              Address and port the LDAP server is bound to. Setting this to an empty string disables the LDAP interface.
> +            '';
> +            example = "[::1]:636";
> +            default = "";

I agree that filtering out null values is a better approach than removing options. CC @Flakebi
