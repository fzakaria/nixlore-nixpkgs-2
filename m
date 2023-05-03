From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] r2modman: init at 3.1.42
Date: Wed, 03 May 2023 22:36:55 +0000
Message-ID: <229551.rc1184369497@nixpkgs.nixlore.dev>
In-Reply-To: <229551.patch.d5ee2c96ec7d@nixpkgs.nixlore.dev>
References: <229551@nixpkgs.nixlore.dev> <229551.patch.d5ee2c96ec7d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229551#discussion_r1184369497
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/r2modman/default.nix b/pkgs/games/r2modman/default.nix
> @@ -0,0 +1,79 @@
> [...]
> +      categories = [ "Game" ];
> +      keywords = [ "launcher" "mod manager" "thunderstore" ];
> +    })
> +  ];
> +
> +  passthru.updateScript = gitUpdater {
> +    rev-prefix = "v";
> +  };

This won't work with `mkYarnPackage` will it? Since it won't download the updated package.json and yarn.lock or generate a new yarn.nix

We could probably make `nix-update-script` work, though, if we replace the `mkYarnPackage` stuff with `fetchYarnDeps` + `mkDerivation` like in the `teams-for-linux` electron app (which wouldn't even require much change since you're already having to call the yarn builder yourself)
