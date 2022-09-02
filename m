From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gomod2nix: init at 1.5.0
Date: Fri, 02 Sep 2022 05:40:17 +0000
Message-ID: <188272.rc961304910@nixpkgs.nixlore.dev>
In-Reply-To: <188272.rc958623199@nixpkgs.nixlore.dev>
References: <188272@nixpkgs.nixlore.dev> <188272.rc958623199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188272#discussion_r961304910
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/go/gomod2nix/default.nix b/pkgs/build-support/go/gomod2nix/default.nix
> @@ -0,0 +1,431 @@
> [...]
> +      mkInternalPkg = name: src: pkgsBuildBuild.runCommand "gomod2nix-${name}"
> +        {
> +          inherit (pkgsBuildBuild.go) GOOS GOARCH;
> +          nativeBuildInputs = [ pkgsBuildBuild.go ];
> +        } ''
> +        export HOME=$(mktemp -d)
> +        cp ${src} src.go
> +        go build -o $out src.go

No, it's not. Changed.
