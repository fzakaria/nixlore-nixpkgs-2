From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildGoModule: set GOPRIVATE for git.sr.ht
Date: Thu, 26 Jan 2023 02:50:33 +0000
Message-ID: <212354.rc1087391277@nixpkgs.nixlore.dev>
In-Reply-To: <212354.rc1085522908@nixpkgs.nixlore.dev>
References: <212354@nixpkgs.nixlore.dev> <212354.rc1085522908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212354#discussion_r1087391277
X-GitHub-Login: zowoq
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

It won't, this is only set for the vendor FOD.
