From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ibus-theme-tools: init at 4.2.0
Date: Thu, 18 Nov 2021 16:48:40 +0000
Message-ID: <146361.rc752434212@nixpkgs.nixlore.dev>
In-Reply-To: <146361.patch.f77e5fd2d386@nixpkgs.nixlore.dev>
References: <146361@nixpkgs.nixlore.dev> <146361.patch.f77e5fd2d386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146361#discussion_r752434212
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/ibus-theme-tools/default.nix b/pkgs/tools/misc/ibus-theme-tools/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  };
> +
> +  BuildInputs = [ gettext ];
> +
> +  propagatedBuildInputs = with python3Packages; [ tinycss2 pygobject3 ];
> +
> +  # No test.
> +  doCheck = false;

Can we do a pythonImportsCheck instead?

```suggestion
  doCheck = false;

  pythonImportsCheck = [ "ibus_theme_tools" ];
```
