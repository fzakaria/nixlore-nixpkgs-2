From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Init Mobilizon
Date: Thu, 20 May 2021 12:09:51 +0000
Message-ID: <119132.rc636041415@nixpkgs.nixlore.dev>
In-Reply-To: <119132.rc624503862@nixpkgs.nixlore.dev>
References: <119132@nixpkgs.nixlore.dev> <119132.rc624503862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119132#discussion_r636041415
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

I would discourage the use of FTP actually, I just used it as an example of another (maybe even older) way of doing backups ^^

The remote shell can be used without issue (I could test it) by any other user having access to the service, since it just uses inet sockets and the cookie for authentication
