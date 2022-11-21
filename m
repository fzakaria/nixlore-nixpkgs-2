From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] coder: fix web frontend building
Date: Mon, 21 Nov 2022 19:03:11 +0000
Message-ID: <197613.rc1028422974@nixpkgs.nixlore.dev>
In-Reply-To: <197613.patch.56ecab709a5a@nixpkgs.nixlore.dev>
References: <197613@nixpkgs.nixlore.dev> <197613.patch.56ecab709a5a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197613#discussion_r1028422974
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/coder.nix b/nixos/modules/services/web-apps/coder.nix
> @@ -0,0 +1,165 @@
> [...]
> +
> +      postgresqlUrl = mkOption {
> +        type = types.nullOr types.str;
> +        description = lib.mdDoc ''
> +          Coder uses a PostgreSQL database to store users, workspace metadata, and other deployment information.
> +        '';
> +        default = null;
> +        example = "user=coder database=coder host=/run/postgresql sslmode=disable";

Can we make the example the default and enable nixos' postgres service and set it up?
