From: "nim65s" <nim65s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pinocchio: 2.6.19 -> 2.6.20
Date: Thu, 10 Aug 2023 06:35:49 +0000
Message-ID: <248118.rc1289625040@nixpkgs.nixlore.dev>
In-Reply-To: <248118.rc1289210980@nixpkgs.nixlore.dev>
References: <248118@nixpkgs.nixlore.dev> <248118.rc1289210980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248118#discussion_r1289625040
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/example-robot-data/default.nix b/pkgs/development/libraries/example-robot-data/default.nix
> @@ -33,6 +33,7 @@ stdenv.mkDerivation (finalAttrs: {
>    ];
>  
>    doCheck = true;
> +  preCheck = "ln -s /build/source /build/${finalAttrs.pname}";

ln syntax is different ? On linux this make a `../../example-robot-data` symlink to `../../../../source`:
```
nixbld@localhost:/var/lib/cntr/build/source/build$ file ../../source
../../source: directory
nixbld@localhost:/var/lib/cntr/build/source/build$ file ../../example-robot-data       
../../example-robot-data: broken symbolic link to ../../source
nixbld@localhost:/var/lib/cntr/build/source/build$ ls ../../example-robot-data/robots
ls: cannot access '../../example-robot-data/robots': No such file or directory
