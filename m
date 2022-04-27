From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Pgadmin update 6.8, fix build breakage on master
Date: Wed, 27 Apr 2022 18:31:59 +0000
Message-ID: <169370.rc860128385@nixpkgs.nixlore.dev>
In-Reply-To: <169370.rc859919509@nixpkgs.nixlore.dev>
References: <169370@nixpkgs.nixlore.dev> <169370.rc859919509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169370#discussion_r860128385
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/pgadmin/default.nix b/pkgs/tools/admin/pgadmin/default.nix
> @@ -25,9 +27,78 @@ let
> [...]
> +      disabledTests = (oldAttrs.disabledTests or [ ]) ++ [
> +        "test_aborting"
> +      ];
> +    });
> +    flask-paranoid = prev.flask-paranoid.overridePythonAttrs (oldAttrs: rec {
> +      # Nothing of interest changed from 0.2 to 0.3
> +      doCheck = false;
> +    });

The package tests work fine on their own. Just in combination with the `flask` and `werkzeug` downgrade they fail here.
All 6 tests fail, so we just disable them here.
