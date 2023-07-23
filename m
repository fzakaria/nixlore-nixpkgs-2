From: "qbit" <qbit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] go_1_21: init at 1.21rc3
Date: Sun, 23 Jul 2023 01:23:05 +0000
Message-ID: <238100.rc1271366992@nixpkgs.nixlore.dev>
In-Reply-To: <238100.rc1264404941@nixpkgs.nixlore.dev>
References: <238100@nixpkgs.nixlore.dev> <238100.rc1264404941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238100#discussion_r1271366992
X-GitHub-Login: qbit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/go/module.nix b/pkgs/build-support/go/module.nix
> @@ -85,6 +87,7 @@ let
>        runHook preConfigure
>        export GOCACHE=$TMPDIR/go-cache
>        export GOPATH="$TMPDIR/go"
> +      export GOPROXY="''${GOPROXY:-direct}" # respect impureEnvVars

From my understanding of:
>  When GOTOOLCHAIN is set to local, the go command always runs the bundled Go toolchain.

We only need to set GOTOOLCHAIN to address the toolchain downloading concern.. Setting GOPROXY will impact module fetching as well as (if we didn't already have it as `local` toolchain fetching)
