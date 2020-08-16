From: "kwohlfahrt" <kwohlfahrt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] nixos/openldap: switch to slapd.d configuration with structured settings
Date: Sun, 16 Aug 2020 14:41:25 +0000
Message-ID: <94610.rc471120934@nixpkgs.nixlore.dev>
In-Reply-To: <94610.rc471063752@nixpkgs.nixlore.dev>
References: <94610@nixpkgs.nixlore.dev> <94610.rc471063752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94610#discussion_r471120934
X-GitHub-Login: kwohlfahrt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/openldap.nix b/nixos/modules/services/databases/openldap.nix
> @@ -77,58 +135,101 @@ in
>          example = [ "ldaps:///" ];
>        };
>  
> +      settings = mkOption {
> +        type = ldapAttrsType;
> +        description = "Configuration for OpenLDAP, in OLC format";

This is discussed in detail [here](https://www.openldap.org/doc/admin24/slapdconf2.html), to quote:

> Some of the entries listed above have a numeric index "{X}" in their names. While most configuration settings have an inherent ordering dependency (i.e., one setting must take effect before a subsequent one may be set), LDAP databases are inherently unordered. The numeric index is used to enforce a consistent ordering in the configuration database, so that all ordering dependencies are preserved. In most cases the index does not have to be provided; it will be automatically generated based on the order in which entries are created.

For [example](https://openldap.org/doc/admin24/access-control.html):
```
olcAccess: {0}to attrs=member,entry
     by dnattr=member selfwrite
olcAccess: {1}to dn.children="dc=example,dc=com"
     by * search
olcAccess: {2}to dn.children="dc=com"
     by * read
```

If the index (`{X}`) is not specified, it is auto-generated based on the order in which the attributes are specified. This is why all members of `attrs` take a single value or a list, if a list is provided, the attributes will be inserted in order of the list, but the user can include `{X}` to override the position. I'm not sure how this interacts with file-path style values, which are included from a file at runtime though...
