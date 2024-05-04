From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/{consul-template,vault-agent}: init
Date: Sat, 04 May 2024 12:35:40 +0000
Message-ID: <216230.rc1589978813@nixpkgs.nixlore.dev>
In-Reply-To: <216230.rc1105534322@nixpkgs.nixlore.dev>
References: <216230@nixpkgs.nixlore.dev> <216230.rc1105534322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216230#discussion_r1589978813
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/ids.nix b/nixos/modules/misc/ids.nix
> @@ -356,6 +356,7 @@ in
>        rstudio-server = 324;
>        localtimed = 325;
>        automatic-timezoned = 326;
> +      vault-agent = 327;

@pennae What is "dynamic assignment (distinct from DynamicUser!)"?

If you mean just declaring a `users.users.*` without specifying an ID, and letting NixOS create a user with arbitray ID: That is bad practice because each system may then get a different users. That creates all kinds of problems, including that you

* cannot `rsync -a` `/var` data across servers in a fleet
* cannot restore NixOS from a backup of `/var` on the same machine because you might have different IDs this time
