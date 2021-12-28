From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/maddy: Better description, user and group handling
Date: Tue, 28 Dec 2021 18:57:50 +0000
Message-ID: <150846.rc776035977@nixpkgs.nixlore.dev>
In-Reply-To: <150846.rc769687633@nixpkgs.nixlore.dev>
References: <150846@nixpkgs.nixlore.dev> <150846.rc769687633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150846#discussion_r776035977
X-GitHub-Login: onny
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

Oh this is a very good recommendation! Thanks
