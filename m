From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] waypoint: init at 0.1.5
Date: Sun, 20 Dec 2020 02:33:07 +0000
Message-ID: <103754.rc546310626@nixpkgs.nixlore.dev>
In-Reply-To: <103754.patch.6c839492e845@nixpkgs.nixlore.dev>
References: <103754@nixpkgs.nixlore.dev> <103754.patch.6c839492e845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103754#discussion_r546310626
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/waypoint/default.nix b/pkgs/applications/networking/cluster/waypoint/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +
> +  buildPhase = ''
> +    CGO_ENABLED=0 go build -ldflags '-w -extldflags "-static"' -o ./internal/assets/ceb/ceb ./cmd/waypoint-entrypoint
> +    cd internal/assets
> +    go-bindata -pkg assets -o prod.go -tags assetsembedded ./ceb
> +    cd ../../
> +    CGO_ENABLED=0 go build -ldflags '-X github.com/hashicorp/waypoint/version.GitDescribe=v${version}' -tags assetsembedded -o ./waypoint ./cmd/waypoint
> +    CGO_ENABLED=0 go build -tags assetsembedded -o ./waypoint-entrypoint ./cmd/waypoint-entrypoint

```suggestion
    CGO_ENABLED=0 go build -ldflags '-s -w' -tags assetsembedded -o ./waypoint-entrypoint ./cmd/waypoint-entrypoint
```
