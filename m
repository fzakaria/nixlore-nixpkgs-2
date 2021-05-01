From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Init Mobilizon
Date: Sat, 01 May 2021 13:41:59 +0000
Message-ID: <119132.rc624511973@nixpkgs.nixlore.dev>
In-Reply-To: <119132.rc624503862@nixpkgs.nixlore.dev>
References: <119132@nixpkgs.nixlore.dev> <119132.rc624503862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119132#discussion_r624511973
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/mobilizon.nix b/nixos/modules/services/web-apps/mobilizon.nix
> @@ -0,0 +1,358 @@
> [...]
> +      ];
> +      extraPlugins = with postgresql.pkgs; [ postgis ];
> +    };
> +
> +    users.users.${user} = {
> +      description = "Mobilizon daemon user";
> +      group = group;
> +      isSystemUser = true;

Yes, the mobilizon user is only useful to run the Mobilizon software. So by convention it should not have a UID >= 1000, which are reserved for "normal" users. Putting an explicit uid is a hassle, because you have to centralize uids to avoid collisions with other services, so to my understanding, `isSystemUser` is just a way to ask the script that generates user to generate a uid < 1000
