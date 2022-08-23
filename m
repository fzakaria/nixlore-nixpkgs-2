From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] gomod2nix: init at 1.3.0
Date: Tue, 23 Aug 2022 20:01:02 +0000
Message-ID: <188035.rc953060283@nixpkgs.nixlore.dev>
In-Reply-To: <188035.rc953044264@nixpkgs.nixlore.dev>
References: <188035@nixpkgs.nixlore.dev> <188035.rc953044264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188035#discussion_r953060283
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/gomod2nix/builder/default.nix b/pkgs/development/tools/gomod2nix/builder/default.nix
> @@ -0,0 +1,387 @@
> [...]
> +          export GOCACHE=$TMPDIR/go-cache
> +          export GOPATH="$TMPDIR/go"
> +          export GOSUMDB=off
> +          export GOPROXY=off
> +          cd "$modRoot"
> +          if [ -n "${vendorEnv}" ]; then
> +              rm -rf vendor
> +              ln -s ${vendorEnv} vendor

Linking probably doesn't work with things like this either?

https://github.com/NixOS/nixpkgs/blob/958b6553eab33f098c97832297539b279c5bf15c/pkgs/applications/networking/cluster/terraform/default.nix#L32-L36
