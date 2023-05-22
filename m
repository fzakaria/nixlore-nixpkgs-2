From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/gotosocial: init
Date: Mon, 22 May 2023 19:19:25 +0000
Message-ID: <232862.rc1200940956@nixpkgs.nixlore.dev>
In-Reply-To: <232862.patch.45ffb3351448@nixpkgs.nixlore.dev>
References: <232862@nixpkgs.nixlore.dev> <232862.patch.45ffb3351448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232862#discussion_r1200940956
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/gotosocial.nix b/nixos/modules/services/web-apps/gotosocial.nix
> @@ -0,0 +1,176 @@
> [...]
> +
> +    db-type = "sqlite";
> +    db-address = "/var/lib/gotosocial/database.sqlite";
> +  };
> +  gotosocial-admin = pkgs.writeShellScriptBin "gotosocial-admin" ''
> +    exec systemd-run \
> +      -u gotosocial-admin.service \
> +      -p DynamicUser=yes \

Does dynamic user scale with lots of files? I think it is questionable to use it here
