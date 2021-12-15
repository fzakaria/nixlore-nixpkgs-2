From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/maddy: Better description, user and group handling
Date: Wed, 15 Dec 2021 14:39:20 +0000
Message-ID: <150846.rc769687633@nixpkgs.nixlore.dev>
In-Reply-To: <150846.patch.71c423671bce@nixpkgs.nixlore.dev>
References: <150846@nixpkgs.nixlore.dev> <150846.patch.71c423671bce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150846#discussion_r769687633
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/maddy.nix b/nixos/modules/services/mail/maddy.nix
> @@ -220,20 +233,14 @@ in {
> [...]
> -        home = "/var/lib/maddy";
> -        createHome = true;
> -        isSystemUser = true;
> -      };
> +    users.users.${cfg.user} = {
> +      description = "Maddy mail transfer agent user";
> +      uid = config.ids.uids.maddy;
> +      group = cfg.group;

This isn't a great pattern - and you don't see it very often in NixOS. You can easily run into conflicts if you apply settings to arbitrary users, and you often override what users want/expect. It is best to conditionally provision users and groups based on whether the default value has been selected or not (ie. `users.users = optionalAttrs (cfg.user == "maddy") {`).

Instead of this change, I would suggest you improve the description of the `user` and `group` options, as per https://github.com/NixOS/nixpkgs/pull/148043.
