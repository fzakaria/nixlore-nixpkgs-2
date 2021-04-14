From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Add podgrab package and module
Date: Wed, 14 Apr 2021 17:59:41 +0000
Message-ID: <119443.rc613461401@nixpkgs.nixlore.dev>
In-Reply-To: <119443.rc613449306@nixpkgs.nixlore.dev>
References: <119443@nixpkgs.nixlore.dev> <119443.rc613449306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119443#discussion_r613461401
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

Sure! DynamicUser works well with groups; you can set a Group attribute on the systemd unit and systemd will make sure the user (named, if necessary) is a member of the group for the lifetime of the process.

I don't actually know what systemd does if your named User already exists; if someone explicitly specifies a user it probably makes sense to turn DynamicUser off.
