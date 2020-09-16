From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] nixos/openldap: switch to slapd.d configuration with structured settings
Date: Wed, 16 Sep 2020 06:11:14 +0000
Message-ID: <94610.rc489186176@nixpkgs.nixlore.dev>
In-Reply-To: <94610.patch.db5bb4e26bb1@nixpkgs.nixlore.dev>
References: <94610@nixpkgs.nixlore.dev> <94610.patch.db5bb4e26bb1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94610#discussion_r489186176
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/openldap.nix b/nixos/modules/services/databases/openldap.nix
> @@ -1,43 +1,105 @@
> [...]
> +      })
> +      (types.submodule {
> +        options = {
> +          base64 = mkOption {
> +            type = types.str;
> +            description = ''
> +              A base64-encoded LDAP attribute. Useful for storing values which
> +              contain special characters (e.g. newlines) in LDIF files.

Does this force all strings to be base64 encoded?
