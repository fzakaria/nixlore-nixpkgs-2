From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kanidm: init at 1.1.0-alpha.8, add module
Date: Wed, 09 Feb 2022 22:14:40 +0000
Message-ID: <143134.rc803133881@nixpkgs.nixlore.dev>
In-Reply-To: <143134.patch.305573f8a6c9@nixpkgs.nixlore.dev>
References: <143134@nixpkgs.nixlore.dev> <143134.patch.305573f8a6c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143134#discussion_r803133881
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

I think we need to filter out options that are not set. Currently the startup fails like so:

> kanidmd[417128]: Could not parse ldap server address  -> AddrParseError(())
> kanidmd[417128]: Failed to start server core!
