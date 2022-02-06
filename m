From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kanidm: init at 1.1.0-alpha.8, add module
Date: Sun, 06 Feb 2022 21:03:25 +0000
Message-ID: <143134.rc800232869@nixpkgs.nixlore.dev>
In-Reply-To: <143134.patch.305573f8a6c9@nixpkgs.nixlore.dev>
References: <143134@nixpkgs.nixlore.dev> <143134.patch.305573f8a6c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143134#discussion_r800232869
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/kanidm.nix b/nixos/modules/services/security/kanidm.nix
> @@ -0,0 +1,335 @@
> [...]
> +        options = {
> +          bindaddress = lib.mkOption {
> +            description = "Address/port combination the webserver binds to.";
> +            example = "[::1]:8443";
> +            type = lib.types.str;
> +          };
> +          ldapbindaddress = lib.mkOption {
> +            description = "Address/port combination the emulated ldap server binds to.";

```suggestion
            description = ''
              Address and port the LDAP server is bound to. Setting this to an empty string disables the LDAP interface.
            '';
```

Better explains the behaviour of the default value.
