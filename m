From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luaPackages.magick: init at 1.6.0
Date: Tue, 18 Jul 2023 13:48:50 +0000
Message-ID: <243687.rc1266805383@nixpkgs.nixlore.dev>
In-Reply-To: <243687.rc1266455776@nixpkgs.nixlore.dev>
References: <243687@nixpkgs.nixlore.dev> <243687.rc1266455776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243687#discussion_r1266805383
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/lua-modules/generated-packages.nix b/pkgs/development/lua-modules/generated-packages.nix
> @@ -2416,6 +2416,37 @@ buildLuarocksPackage {
> [...]
> +  "fetchLFS": false,
> +  "fetchSubmodules": true,
> +  "deepClone": false,
> +  "leaveDotGit": false
> +}
> + '') ["date" "path"]) ;
> +
> +  disabled = (lua.luaversion != "5.1");

Did I do this right? Not sure since `(lua5_1.withPackages(ps: with ps; [ magick ]))` doesn't refuse to evaluate. https://github.com/NixOS/nixpkgs/compare/44216336d88592a8c7c5feb2c2a6fa75f5f4f9b3..6e0f491d657d5f8220537191954c057a5d872789
