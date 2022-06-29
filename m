From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fastly: init at 3.1.0
Date: Wed, 29 Jun 2022 11:38:52 +0000
Message-ID: <179467.rc909523532@nixpkgs.nixlore.dev>
In-Reply-To: <179467.rc909416315@nixpkgs.nixlore.dev>
References: <179467@nixpkgs.nixlore.dev> <179467.rc909416315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179467#discussion_r909523532
X-GitHub-Login: azahi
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

You can override `buildGoModule` to use a different Go version like this:
```nix
  fastly = callPackage ../misc/fastly {
    buildGoModule = buildGo118Module;
  };
```

As for commit SHA, you can just specify it like [this](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/servers/trickster/trickster.nix#L9).

You shouldn't add a separate `go` input. You can just pass a Go version like [this](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/servers/trickster/trickster.nix#L30) instead. You can also try to somehow inherit `go` from the `buildGoModule` [derivation](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/go-modules/generic/default.nix#L1) but I couldn't figure how to do that properly when I was trying that.
