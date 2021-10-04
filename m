From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos.mautrix-facebook: init module
Date: Mon, 04 Oct 2021 21:32:03 +0000
Message-ID: <137438.rc721732262@nixpkgs.nixlore.dev>
In-Reply-To: <137438.patch.ed5403efc317@nixpkgs.nixlore.dev>
References: <137438@nixpkgs.nixlore.dev> <137438.patch.ed5403efc317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137438#discussion_r721732262
X-GitHub-Login: pacien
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

Instead of always allocating some user account, this could be set only when `configurePostgresql` is enabled.

Also, I think you might have to register some fixed IDs in `nixos/modules/misc/ids.nix` when creating such user accounts and groups in a module (to check).
