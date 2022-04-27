From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Pgadmin update 6.8, fix build breakage on master
Date: Wed, 27 Apr 2022 15:08:35 +0000
Message-ID: <169370.rc859919509@nixpkgs.nixlore.dev>
In-Reply-To: <169370.patch.0c8e4f4f1909@nixpkgs.nixlore.dev>
References: <169370@nixpkgs.nixlore.dev> <169370.patch.0c8e4f4f1909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169370#discussion_r859919509
X-GitHub-Login: SuperSandro2000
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

```suggestion
```
If the tests are failing we should fix it in the package itself.
