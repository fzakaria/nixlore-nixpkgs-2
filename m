From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] syncthing: fix cross
Date: Thu, 16 Feb 2023 06:35:11 +0000
Message-ID: <216596.rc1108065884@nixpkgs.nixlore.dev>
In-Reply-To: <216596.patch.d484961ba8a3@nixpkgs.nixlore.dev>
References: <216596@nixpkgs.nixlore.dev> <216596.patch.d484961ba8a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216596#discussion_r1108065884
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/syncthing/default.nix b/pkgs/applications/networking/syncthing/default.nix
> @@ -22,7 +48,9 @@ let
>  
>        buildPhase = ''
>          runHook preBuild
> -        go run build.go -no-upgrade -version v${version} build ${target}

the go compiler (just like clang) supports all the targets in a single binary. So we can set `GOOS="${pkgsBuildBuild.go.GOOS}" GOARCH="${pkgsBuildBuild.go.GOARCH}"` and everything just work.
