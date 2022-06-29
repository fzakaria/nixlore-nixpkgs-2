From: "ereslibre" <ereslibre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fastly: init at 3.1.0
Date: Wed, 29 Jun 2022 09:34:02 +0000
Message-ID: <179467.rc909416315@nixpkgs.nixlore.dev>
In-Reply-To: <179467.patch.9d7932e34994@nixpkgs.nixlore.dev>
References: <179467@nixpkgs.nixlore.dev> <179467.patch.9d7932e34994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179467#discussion_r909416315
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

I'm not happy about this. Being strict, this prints:

```
❯ result/bin/fastly version
Fastly CLI version v3.1.0 (v3.1.0)
Built with 1.17.11
```

Whereas the original binary prints:

```
./fastly version
Fastly CLI version v3.1.0 (7844f9f)
Built with go version go1.18.3 linux/amd64
```

The resulting string on the official binary is the result of running `go version`, but I don't see a clear way of running the same go version that has been called for `buildGoModule` and then capture the result of running `go version` so that I can pass that to the `-X` argument when building.
