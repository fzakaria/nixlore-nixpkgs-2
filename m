From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/pgadmin4: init
Date: Sat, 26 Feb 2022 13:25:09 +0000
Message-ID: <161521.rc815310746@nixpkgs.nixlore.dev>
In-Reply-To: <161521.patch.42a5831e6235@nixpkgs.nixlore.dev>
References: <161521@nixpkgs.nixlore.dev> <161521.patch.42a5831e6235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161521#discussion_r815310746
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/admin/pgadmin.nix b/nixos/modules/services/admin/pgadmin.nix
> @@ -0,0 +1,128 @@
> [...]
> +      # we're adding this optionally so just in case there's any race it'll be caught
> +      # in case postgres doesn't start, pgadmin will just start normally
> +      wants = [ "postgresql.service" ];
> +
> +      path = [ config.services.postgresql.package pkgs.coreutils pkgs.bash ];
> +
> +      preStart = ''
> +        # TODO: rewrite to expect script?

seems like that would be extra work with no real benefit - if the setup fails in the next version we'd notice, and there's no reason to wait interactively.
