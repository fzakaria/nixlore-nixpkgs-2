From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] syncthing: fix cross
Date: Thu, 16 Feb 2023 08:39:22 +0000
Message-ID: <216596.rc1108165679@nixpkgs.nixlore.dev>
In-Reply-To: <216596.rc1108065884@nixpkgs.nixlore.dev>
References: <216596@nixpkgs.nixlore.dev> <216596.rc1108065884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216596#discussion_r1108165679
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/syncthing/default.nix b/pkgs/applications/networking/syncthing/default.nix
> @@ -22,7 +48,9 @@ let
>  
>        buildPhase = ''
>          runHook preBuild
> -        go run build.go -no-upgrade -version v${version} build ${target}

Can not confirm:


```
syncthing-armv7l-unknown-linux-gnueabihf> building
syncthing-armv7l-unknown-linux-gnueabihf> ++ export GOOS=linux GOARCH=amd64
syncthing-armv7l-unknown-linux-gnueabihf> ++ GOOS=linux
syncthing-armv7l-unknown-linux-gnueabihf> ++ GOARCH=amd64
syncthing-armv7l-unknown-linux-gnueabihf> ++ go build build.go
syncthing-armv7l-unknown-linux-gnueabihf> # runtime/cgo
syncthing-armv7l-unknown-linux-gnueabihf> armv7l-unknown-linux-gnueabihf-gcc: error: unrecognized command-line option '-m64'
```

It uses the wrong CC / linker
