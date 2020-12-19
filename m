From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mongodb: fix running initialScript without a set root password
Date: Sat, 19 Dec 2020 15:31:34 +0000
Message-ID: <99037.rc546250638@nixpkgs.nixlore.dev>
In-Reply-To: <99037.patch.ecb0291e1a53@nixpkgs.nixlore.dev>
References: <99037@nixpkgs.nixlore.dev> <99037.patch.ecb0291e1a53@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99037#discussion_r546250638
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/mongodb.nix b/nixos/modules/services/databases/mongodb.nix
> @@ -176,7 +176,7 @@ in
>          postStart = ''
>              if test -e "${cfg.dbpath}/.first_startup"; then
>                ${optionalString (cfg.initialScript != null) ''
> -                ${mongodb}/bin/mongo -u root -p ${cfg.initialRootPassword} admin "${cfg.initialScript}"
> +                ${mongodb}/bin/mongo ${optionalString (cfg.initialRootPassword != null) "-u root -p ${cfg.initialRootPassword}"} admin "${cfg.initialScript}"

```suggestion
                ${mongodb}/bin/mongo ${optionalString (cfg.enableAuth) "-u root -p ${cfg.initialRootPassword}"} admin "${cfg.initialScript}"
```

I think that should use `enableAuth`, since `enableAuth` guarantees that a password is set, but not the other way around (the root user may not exist even though `initialRootPassword` is non-null.
