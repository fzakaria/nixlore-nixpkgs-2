From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] go_1_21: init at 1.21rc3
Date: Mon, 24 Jul 2023 00:42:08 +0000
Message-ID: <238100.rc1271611884@nixpkgs.nixlore.dev>
In-Reply-To: <238100.rc1264404941@nixpkgs.nixlore.dev>
References: <238100@nixpkgs.nixlore.dev> <238100.rc1264404941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238100#discussion_r1271611884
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

> In that case, I think setting it to https://proxy.golang.org,direct is the best approach (assuming it fixes the error).

I expect people probably won't like that `proxy.golang.org` is set here even although it is the default that we've been using anyway.

> The `''` in the var value seems like a typo to me?

It isn't a typo, need to escape `${}`.
