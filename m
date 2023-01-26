From: "qbit" <qbit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildGoModule: set GOPRIVATE for git.sr.ht
Date: Thu, 26 Jan 2023 02:43:02 +0000
Message-ID: <212354.rc1087388541@nixpkgs.nixlore.dev>
In-Reply-To: <212354.rc1085522908@nixpkgs.nixlore.dev>
References: <212354@nixpkgs.nixlore.dev> <212354.rc1085522908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212354#discussion_r1087388541
X-GitHub-Login: qbit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/go/module.nix b/pkgs/build-support/go/module.nix
> @@ -98,6 +98,8 @@ let
>        runHook preConfigure
>        export GOCACHE=$TMPDIR/go-cache
>        export GOPATH="$TMPDIR/go"
> +      # https://sourcehut.org/blog/2023-01-09-gomodulemirror/
> +      export GOPRIVATE=git.sr.ht

The only mention of GOPRIVATE I have been able to find is in a [home-manager module](https://github.com/nix-community/home-manager/blob/master/modules/programs/go.nix#L63-L73).

I don't think this would have impact on home-manager's stuff though (haven't extensively looked..).
