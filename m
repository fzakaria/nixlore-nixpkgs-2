From: "softinio" <softinio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plausible: 1.4.4 -> 1.5.1
Date: Sun, 20 Aug 2023 22:20:58 +0000
Message-ID: <229201.rc1299443566@nixpkgs.nixlore.dev>
In-Reply-To: <229201.rc1299431098@nixpkgs.nixlore.dev>
References: <229201@nixpkgs.nixlore.dev> <229201.rc1299431098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229201#discussion_r1299443566
X-GitHub-Login: softinio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/plausible.nix b/nixos/modules/services/web-apps/plausible.nix
> @@ -248,6 +248,7 @@ in {
>              # setup
>              ${cfg.package}/createdb.sh
>              ${cfg.package}/migrate.sh
> +            ${cfg.package}/bin/plausible eval '(Plausible.Release.prepare() ; Plausible.Auth.create_user("${ADMIN_USER_NAME}", "${ADMIN_USER_EMAIL}", "${ADMIN_USER_PWD}"))'

I had issues with my laptop yesterday so relied on ofborg foolishly and check didn't give me a reason to look at logs. 

Fixing local env now to reproduce and fix. Thanks for spotting this.

I always think of CI as more reliable outcome than local as I tinker a lot on my local. Guess lesson learnt both important and check logs even with a check mark.

Whilst I fix my local to reproduce locally I did make the change removing the brackets and push my branch.
