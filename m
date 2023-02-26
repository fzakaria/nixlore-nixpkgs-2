From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deepin.dde-daemon: init at 5.14.122
Date: Sun, 26 Feb 2023 23:43:12 +0000
Message-ID: <217806.rc1118175557@nixpkgs.nixlore.dev>
In-Reply-To: <217806.rc1118006595@nixpkgs.nixlore.dev>
References: <217806@nixpkgs.nixlore.dev> <217806.rc1118006595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217806#discussion_r1118175557
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/deepin/go-package/dde-daemon/default.nix b/pkgs/desktops/deepin/go-package/dde-daemon/default.nix
> @@ -0,0 +1,229 @@
> [...]
> +
> +  buildPhase = ''
> +    runHook preBuild
> +    GOPATH="$GOPATH:${go-dbus-factory}/share/gocode"
> +    GOPATH="$GOPATH:${go-gir-generator}/share/gocode"
> +    GOPATH="$GOPATH:${go-lib}/share/gocode"
> +    GOPATH="$GOPATH:${dde-api}/share/gocode"
> +    make -C go/src/${goPackagePath}

buildGoPackage is probably overwriting this by default
