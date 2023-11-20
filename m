From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zitadel: init at 2.37.2; nixos/zitadel: init
Date: Mon, 20 Nov 2023 16:20:44 +0000
Message-ID: <254896.rc1399449007@nixpkgs.nixlore.dev>
In-Reply-To: <254896.patch.bea0bc8bdf9b@nixpkgs.nixlore.dev>
References: <254896@nixpkgs.nixlore.dev> <254896.patch.bea0bc8bdf9b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254896#discussion_r1399449007
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zi/zitadel/package.nix b/pkgs/by-name/zi/zitadel/package.nix
> @@ -0,0 +1,150 @@
> [...]
> +    go generate internal/notification/statik/generate.go
> +    go generate internal/statik/generate.go
> +
> +    mkdir -p docs/apis/assets
> +    go run internal/api/assets/generator/asset_generator.go -directory=internal/api/assets/generator/ -assets=docs/apis/assets/assets.md
> +
> +    cp -r ${passthru.console}/* internal/api/ui/console/static
> +    CGO_ENABLED=0 go build -o zitadel -v -ldflags="-s -w -X 'github.com/zitadel/zitadel/cmd/build.version=${version}'"

Is there a good reason not to use [`ldflags`](https://ryantm.github.io/nixpkgs/languages-frameworks/go/#var-go-ldflags)?

Now if I want to make a debug build of zitadel, I have to use `nix build --impure --expr '(import <nixpkgs> {}).zitadel.overrideAttrs (old: { buildPhase = builtins.replaceStrings [ "-s -w" ] [ "" ] old.buildPhase; })'`.
