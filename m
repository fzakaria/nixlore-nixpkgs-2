From: "yihuang" <yihuang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go_1_21: bootstrap from 1.21
Date: Mon, 21 Aug 2023 03:30:29 +0000
Message-ID: <246935.rc1299557434@nixpkgs.nixlore.dev>
In-Reply-To: <246935.rc1288448924@nixpkgs.nixlore.dev>
References: <246935@nixpkgs.nixlore.dev> <246935.rc1288448924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246935#discussion_r1299557434
X-GitHub-Login: yihuang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/go/module.nix b/pkgs/build-support/go/module.nix
> @@ -85,6 +87,9 @@ let
>        runHook preConfigure
>        export GOCACHE=$TMPDIR/go-cache
>        export GOPATH="$TMPDIR/go"
> +      # fixes 'GOPROXY list is not the empty string, but contains no entries'
> +      # "https://proxy.golang.org,direct" is the go default
> +      export GOPROXY="''${GOPROXY:-"https://proxy.golang.org,direct"}" # respect impureEnvVars

> we just need to install the `go.env` into GOROOT. https://github.com/golang/go/blob/master/go.env [golang/go#57179](https://github.com/golang/go/issues/57179)

fixed: https://github.com/NixOS/nixpkgs/pull/250472
