From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] micropad: init at 3.30.6
Date: Sun, 20 Mar 2022 19:02:17 +0000
Message-ID: <164937.rc830659563@nixpkgs.nixlore.dev>
In-Reply-To: <164937.patch.6d6dfc8fdf04@nixpkgs.nixlore.dev>
References: <164937@nixpkgs.nixlore.dev> <164937.patch.6d6dfc8fdf04@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164937#discussion_r830659563
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/micropad/default.nix b/pkgs/applications/office/micropad/default.nix
> @@ -0,0 +1,100 @@
> [...]
> +      hash = "sha256-aqshYbVrQg6tYtTlO91FGiH7DuueOA0OU5KGCVc7XvI=";
> +    };
> +
> +    packageJSON = ./package.json;
> +    yarnLock = ./yarn.lock;
> +    yarnNix = ./yarn.nix;
> +
> +    nativeBuildInputs = [copyDesktopItems makeWrapper] ++ lib.optionals stdenv.isDarwin [desktopToDarwinBundle];

```suggestion
    nativeBuildInputs = [ copyDesktopItems makeWrapper ]
      ++ lib.optionals stdenv.isDarwin [ desktopToDarwinBundle ];
```
