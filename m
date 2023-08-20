From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plausible: 1.4.4 -> 1.5.1
Date: Sun, 20 Aug 2023 21:26:18 +0000
Message-ID: <229201.rc1299437204@nixpkgs.nixlore.dev>
In-Reply-To: <229201.rc1299431098@nixpkgs.nixlore.dev>
References: <229201@nixpkgs.nixlore.dev> <229201.rc1299431098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229201#discussion_r1299437204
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

yes, sorry I did make it a bit confusing by first approving and then commenting.

`no change necessary and PR approved as is.`

I would still like to understand why this passes on ~~hydra~~ ofborg, since to me it looks like it shouldn't have 
`ADMIN_USER_NAME` are set in environment and in my understanding `${ADMIN_USER_NAME}` shouldn't work because its inside of nix string literal and not bash
