From: "euank" <euank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] k3s: v1.22.3+k3s1 -> 1.23.3+k3s1
Date: Sat, 05 Feb 2022 05:03:06 +0000
Message-ID: <158089.rc799965694@nixpkgs.nixlore.dev>
In-Reply-To: <158089.rc799264815@nixpkgs.nixlore.dev>
References: <158089@nixpkgs.nixlore.dev> <158089.rc799264815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158089#discussion_r799965694
X-GitHub-Login: euank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/k3s/default.nix b/pkgs/applications/networking/cluster/k3s/default.nix
> @@ -260,27 +220,79 @@ stdenv.mkDerivation rec {
> [...]
>  
> -  unpackPhase = "true";
> +  # Override the module build phase specifically to skip 'runHook preBuild'
> +  # Why? Because in the 'preBuild' phase for the package, we run 'go generate'.
> +  # The 'go generate' code runs 'go run ./pkg/...' stuff.
> +  # That go generate code thus depends on having a module directory to go run
> +  # stuff... so we can't run the go generate before the module vendoring step.
> +  # But the go-module part of buildGoModule does just that, it runs our

If I remove `proxyVendor`, I get the following:

```
+ go generate
go: inconsistent vendoring in /build/tmp.dri1VHvdKf:
... (omitted lines)
        mvdan.cc/unparam: is replaced in go.mod, but not marked as replaced in vendor/modules.txt

        To ignore the vendor directory, use -mod=readonly or -mod=mod.
        To sync the vendor directory, run:
                go mod vendor
```

The `go generate` here is weird because it does [this](https://github.com/k3s-io/k3s/blob/4f36c82ff771543af6d6010ce41287cdd2f659e7/main.go#L3)

```go
//go:generate go run pkg/codegen/main.go
```

The `go run` there needs access to the `go.mod`'s dependencies in order to build that package to run... and I can't figure out a way to make that work without proxyVendor being set.

It also doesn't seem like `go generate` can be correct during the `preBuild` of the `modBuildPhase`, because necessarily that preBuild is _before_ the `go mod download` is available, but that's required for the generate.

Do you have any idea for things I could try, or other ways to make this work?
