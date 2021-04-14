From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Add podgrab package and module
Date: Wed, 14 Apr 2021 17:41:16 +0000
Message-ID: <119443.rc613449306@nixpkgs.nixlore.dev>
In-Reply-To: <119443.patch.f1b36d19fda8@nixpkgs.nixlore.dev>
References: <119443@nixpkgs.nixlore.dev> <119443.patch.f1b36d19fda8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119443#discussion_r613449306
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/podgrab.nix b/nixos/modules/services/misc/podgrab.nix
> @@ -0,0 +1,69 @@
> [...]
> +        WorkingDirectory = "/var/lib/podgrab/";
> +        StateDirectory = "podgrab";
> +        User = cfg.user;
> +        Group = cfg.group;
> +      };
> +    };
> +
> +    users.users = lib.mkIf (cfg.user == "podgrab") {

Can you use a systemd DynamicUser for this (see https://github.com/NixOS/rfcs/blob/master/rfcs/0052-dynamic-ids.md) instead of creating a user and group?
