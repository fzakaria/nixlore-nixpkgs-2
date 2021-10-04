From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos.mautrix-facebook: init module
Date: Mon, 04 Oct 2021 22:00:58 +0000
Message-ID: <137438.rc721747009@nixpkgs.nixlore.dev>
In-Reply-To: <137438.rc721732262@nixpkgs.nixlore.dev>
References: <137438@nixpkgs.nixlore.dev> <137438.rc721732262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137438#discussion_r721747009
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/mautrix-facebook.nix b/nixos/modules/services/misc/mautrix-facebook.nix
> @@ -0,0 +1,195 @@
> [...]
> +    };
> +  };
> +
> +  config = mkIf cfg.enable {
> +    users.users.mautrix-facebook = {
> +      group = "mautrix-facebook";
> +      isSystemUser = true;
> +    };

I looked into it and don't think I need a uid/gid since this service doesn't write any files.
