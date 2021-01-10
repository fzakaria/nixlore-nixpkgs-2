From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docker: 19.03.4 -> 20.10.2
Date: Sun, 10 Jan 2021 20:34:21 +0000
Message-ID: <108960.rc554619092@nixpkgs.nixlore.dev>
In-Reply-To: <108960.patch.94c6f1a20034@nixpkgs.nixlore.dev>
References: <108960@nixpkgs.nixlore.dev> <108960.patch.94c6f1a20034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108960#discussion_r554619092
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/docker/default.nix b/pkgs/applications/virtualization/docker/default.nix
> @@ -108,71 +152,44 @@ rec {
> [...]
> +      cd ./go/src/${goPackagePath}
>        # Mimic AUTO_GOPATH
>        mkdir -p .gopath/src/github.com/docker/
>        ln -sf $PWD .gopath/src/github.com/docker/cli
>        export GOPATH="$PWD/.gopath:$GOPATH"
>        export GITCOMMIT="${rev}"
>        export VERSION="${version}"
> +      export BUILDTIME="$(date -d @0 -u +"%Y-%m-%dT%H:%M:%SZ")" # 1970-01-01T00:00:00Z

```suggestion
      export BUILDTIME="1970-01-01T00:00:00Z"
```
