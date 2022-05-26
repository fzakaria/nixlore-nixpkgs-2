From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] qjson: qt4 -> qt5, clementine: build without qt4 & remove libechonest
Date: Thu, 26 May 2022 14:38:05 +0000
Message-ID: <174646.rc882739812@nixpkgs.nixlore.dev>
In-Reply-To: <174646.patch.a212889d9ab3@nixpkgs.nixlore.dev>
References: <174646@nixpkgs.nixlore.dev> <174646.patch.a212889d9ab3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174646#discussion_r882739812
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -20159,7 +20157,7 @@ with pkgs;
>  
>    qimageblitz = callPackage ../development/libraries/qimageblitz {};
>  
> -  qjson = callPackage ../development/libraries/qjson { };
> +  qjson = libsForQt5.callPackage ../development/libraries/qjson { };

Libraries must be built for all versions of Qt 5. Please move this to `qt5-packages.nix` (or update your pull request to allow maintainers to edit it).
