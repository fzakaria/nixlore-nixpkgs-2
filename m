From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] go_1_21: init at 1.21rc3
Date: Sat, 22 Jul 2023 04:27:49 +0000
Message-ID: <238100.rc1271242212@nixpkgs.nixlore.dev>
In-Reply-To: <238100.rc1264404941@nixpkgs.nixlore.dev>
References: <238100@nixpkgs.nixlore.dev> <238100.rc1264404941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238100#discussion_r1271242212
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/go/module.nix b/pkgs/build-support/go/module.nix
> @@ -85,6 +87,7 @@ let
>        runHook preConfigure
>        export GOCACHE=$TMPDIR/go-cache
>        export GOPATH="$TMPDIR/go"
> +      export GOPROXY="''${GOPROXY:-direct}" # respect impureEnvVars

> Personally I think keeping it default 

Do you mean the leaving it unset or setting `https://proxy.golang.org,direct`?

I'd prefer not to set it at all but but need to do something to address https://github.com/NixOS/nixpkgs/pull/238100#issuecomment-1601932975.

> and making it overridable is better

Besides setting it via `impureEnvVars`?
