From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plausible: 1.4.4 -> 1.5.1
Date: Sun, 20 Aug 2023 20:29:39 +0000
Message-ID: <229201.rc1299431098@nixpkgs.nixlore.dev>
In-Reply-To: <229201.patch.12ccd282a90c@nixpkgs.nixlore.dev>
References: <229201@nixpkgs.nixlore.dev> <229201.patch.12ccd282a90c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229201#discussion_r1299431098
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

hmm, not sure how this evaluted on hydra, I am getting 

```
error:
       … while evaluating the attribute 'drvPath'

         at /home/kirillvr/.cache/nixpkgs-review/pr-229201-1/nixpkgs/lib/customisation.nix:222:7:

          221|     in commonAttrs // {
          222|       drvPath = assert condition; drv.drvPath;
             |       ^
          223|       outPath = assert condition; drv.outPath;

       … while calling the 'derivationStrict' builtin

         at /builtin/derivation.nix:9:12: (source not available)

       (stack trace truncated; use '--show-trace' to show the full trace)

       error: undefined variable 'ADMIN_USER_NAME'

       at /home/kirillvr/.cache/nixpkgs-review/pr-229201-1/nixpkgs/nixos/modules/services/web-apps/plausible.nix:251:109:

          250|             ${cfg.package}/migrate.sh
          251|             ${cfg.package}/bin/plausible eval '(Plausible.Release.prepare() ; Plausible.Auth.create_user("${ADMIN_USER_NAME}", "${ADMIN_USER_EMAIL}", "${ADMIN_USER_PWD}"))'
             |                                                                                                             ^
          252|             ${optionalString cfg.adminUser.activate ''

```
changing to

`
Plausible.Auth.create_user("$ADMIN_USER_NAME", "$ADMIN_USER_EMAIL", "$ADMIN_USER_PWD"))
`

fixes it for me locally... not sure if some setting on hydra or maybe newer nix ...
