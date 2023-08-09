From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go_1_21: bootstrap from 1.21
Date: Wed, 09 Aug 2023 13:02:52 +0000
Message-ID: <246935.rc1288448924@nixpkgs.nixlore.dev>
In-Reply-To: <246935@nixpkgs.nixlore.dev>
References: <246935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246935#discussion_r1288448924
X-GitHub-Login: SuperSandro2000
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

If I don't set this variable I am always receiving the following error when vendoring something with go:

```
        gopkg.in/yaml.v2 tested by
        gopkg.in/yaml.v2.test imports
        gopkg.in/check.v1: GOPROXY list is not the empty string, but contains no entries
```
