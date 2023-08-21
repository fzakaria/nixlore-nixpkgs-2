From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos/modules: Add timetagger service
Date: Mon, 21 Aug 2023 21:11:04 +0000
Message-ID: <250356.rc1300649051@nixpkgs.nixlore.dev>
In-Reply-To: <250356.patch.6843a398fac8@nixpkgs.nixlore.dev>
References: <250356@nixpkgs.nixlore.dev> <250356.patch.6843a398fac8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250356#discussion_r1300649051
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/timetagger.nix b/nixos/modules/services/web-apps/timetagger.nix
> @@ -0,0 +1,59 @@
> [...]
> +    users = {
> +      users."${cfg.user}" = {
> +        description = "Timetagger user";
> +        group = cfg.group;
> +        isSystemUser = true;
> +      };
> +      groups."${cfg.group}" = { };
> +    };

Remove it.  The point of using dynamic user is to get rid of this.
