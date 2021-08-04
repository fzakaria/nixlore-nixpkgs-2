From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tarsum: init
Date: Wed, 04 Aug 2021 22:39:51 +0000
Message-ID: <132626.rc683005892@nixpkgs.nixlore.dev>
In-Reply-To: <132626.patch.5dde5ea73e53@nixpkgs.nixlore.dev>
References: <132626@nixpkgs.nixlore.dev> <132626.patch.5dde5ea73e53@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132626#discussion_r683005892
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/docker/tarsum.nix b/pkgs/build-support/docker/tarsum.nix
> @@ -0,0 +1,36 @@
> [...]
> +    runHook preBuild
> +    mkdir tarsum
> +    cd tarsum
> +    cp ${./tarsum.go} tarsum.go
> +    export GOPATH=$(pwd)
> +    export GOCACHE="$TMPDIR/go-cache"
> +    mkdir -p src/github.com/docker/docker/pkg
> +    ln -sT ${docker.moby-src}/pkg/tarsum src/github.com/docker/docker/pkg/tarsum

Symlinking the source isn't really compatible with `buildGo{Module,Package}` so I'll leave it as it is for now.

We'll likely need to change this to use go modules and version it when `go` deprecates `GO111MODULE = off` but I don't see much benefit in doing that until it's necessary.
