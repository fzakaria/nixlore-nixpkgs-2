From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fastly: specify go OS and arch explicitly
Date: Tue, 26 Jul 2022 15:02:59 +0000
Message-ID: <182979.rc930080140@nixpkgs.nixlore.dev>
In-Reply-To: <182979.patch.e05e2253c6db@nixpkgs.nixlore.dev>
References: <182979@nixpkgs.nixlore.dev> <182979.patch.e05e2253c6db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182979#discussion_r930080140
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/fastly/default.nix b/pkgs/misc/fastly/default.nix
> @@ -37,7 +37,8 @@ buildGoModule rec {
>    ];
>    preBuild = ''
>      ldflags+=" -X github.com/fastly/cli/pkg/revision.GitCommit=$(cat COMMIT)"
> -    ldflags+=" -X 'github.com/fastly/cli/pkg/revision.GoVersion=$(go version)'"
> +    ldflags+=" -X github.com/fastly/cli/pkg/revision.GoHostOS=${go.GOOS}"
> +    ldflags+=" -X github.com/fastly/cli/pkg/revision.GoHostArch=${go.GOARCH}"

```suggestion
    ldflags+=" -X github.com/fastly/cli/pkg/revision.GoHostOS=${go.GOHOSTOS}"
    ldflags+=" -X github.com/fastly/cli/pkg/revision.GoHostArch=${go.GOHOSTARCH}"
```

https://github.com/fastly/cli/pull/588/files#diff-42e26dc67aed8aa3edb2472b4403288c1699fb6dc47419b9a475f0f224fe4689R17-R18

https://github.com/NixOS/nixpkgs/pull/179467#discussion_r910384851
