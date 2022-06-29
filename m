From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fastly: init at 3.1.0
Date: Wed, 29 Jun 2022 20:27:35 +0000
Message-ID: <179467.rc910384851@nixpkgs.nixlore.dev>
In-Reply-To: <179467.rc910232370@nixpkgs.nixlore.dev>
References: <179467@nixpkgs.nixlore.dev> <179467.rc910232370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179467#discussion_r910384851
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/fastly/default.nix b/pkgs/misc/fastly/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +    "-s"
> +    "-w"
> +    "-X github.com/fastly/cli/pkg/revision.AppVersion=v${version}"
> +    "-X github.com/fastly/cli/pkg/revision.Environment=release"
> +  ];
> +  preBuild = ''
> +    ldflags+=" -X github.com/fastly/cli/pkg/revision.GitCommit=$(cat COMMIT)"
> +    ldflags+=" -X 'github.com/fastly/cli/pkg/revision.GoVersion=$(go version)'"

GoVersion will continue to work too but yes, the more nix-ie way would be to pull from go.

As a note those are the wrong values. It needs to be `go.GOHOSTOS` and °go.GOHOSTARCH` for the build host details rather than build target details

https://github.com/NixOS/nixpkgs/blob/nixos-22.05/pkgs/development/compilers/go/1.17.nix#L201


GOOS and GOARCH for the target (running) system are available in the runtime package. This was covered in the other comment and PR
