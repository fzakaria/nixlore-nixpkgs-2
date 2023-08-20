From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plausible: 1.4.4 -> 1.5.1
Date: Sun, 20 Aug 2023 21:44:49 +0000
Message-ID: <229201.rc1299439268@nixpkgs.nixlore.dev>
In-Reply-To: <229201.patch.12ccd282a90c@nixpkgs.nixlore.dev>
References: <229201@nixpkgs.nixlore.dev> <229201.patch.12ccd282a90c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229201#discussion_r1299439268
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/plausible.nix b/nixos/modules/services/web-apps/plausible.nix
> @@ -248,6 +248,7 @@ in {
>              # setup
>              ${cfg.package}/createdb.sh
>              ${cfg.package}/migrate.sh
> +            ${cfg.package}/bin/plausible eval '(Plausible.Release.prepare() ; Plausible.Auth.create_user("${ADMIN_USER_NAME}", "${ADMIN_USER_EMAIL}", "${ADMIN_USER_PWD}"))'

it definitely fails on ofborg as well, for some reason it just doesn't mark as failed check in github

```
Cannot nix-instantiate `plausible.passthru.tests' because:
error:
       error: undefined variable 'ADMIN_USER_NAME'
       at /var/lib/ofborg/checkout/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/ofborg-evaluator-1/nixos/modules/services/web-apps/plausible.nix:251:109:
          250|             ${cfg.package}/migrate.sh
          251|             ${cfg.package}/bin/plausible eval '(Plausible.Release.prepare() ; Plausible.Auth.create_user("${ADMIN_USER_NAME}", "${ADMIN_USER_EMAIL}", "${ADMIN_USER_PWD}"))'
             |                                                                                                             ^
          252|             ${optionalString cfg.adminUser.activate ''
```
