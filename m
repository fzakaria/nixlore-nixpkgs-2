From: "ereslibre" <ereslibre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fastly: init at 3.1.0
Date: Wed, 29 Jun 2022 10:38:52 +0000
Message-ID: <179467.rc909475125@nixpkgs.nixlore.dev>
In-Reply-To: <179467.rc909416315@nixpkgs.nixlore.dev>
References: <179467@nixpkgs.nixlore.dev> <179467.rc909416315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179467#discussion_r909475125
X-GitHub-Login: ereslibre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/fastly/default.nix b/pkgs/misc/fastly/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +
> +  # Flags as provided by the build automation of the project:
> +  #   https://github.com/fastly/cli/blob/7844f9f54d56f8326962112b5534e5c40e91bf09/.goreleaser.yml#L14-L18
> +  ldflags = ["-s" "-w"] ++ (with lib;
> +    mapAttrsToList (n: v: ''-X "github.com/fastly/cli/pkg/revision.${n}=${v}"'') {
> +      AppVersion = "v${version}";
> +      GitCommit = builtins.substring 0 7 src.rev;
> +      GoVersion = lib.getVersion go;

Also, `buildGoModule` and `go` do not need to match. There are some examples on the tree of using this (e.g. `kubelogin`), but this is not correct in my opinion as the `go` in the tree does not need to forcefully match the `go` used by `buildGoModule`.
