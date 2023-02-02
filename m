From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildGoModule: set GOPRIVATE for git.sr.ht
Date: Thu, 02 Feb 2023 16:30:03 +0000
Message-ID: <212354.rc1094774322@nixpkgs.nixlore.dev>
In-Reply-To: <212354.rc1085522908@nixpkgs.nixlore.dev>
References: <212354@nixpkgs.nixlore.dev> <212354.rc1085522908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212354#discussion_r1094774322
X-GitHub-Login: SuperSandro2000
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

I have a private packages that uses buildGoModule and sets the GOPRIVATE env to the internal github enterprise. This change would have overwritten that.
