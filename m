From: "purpleclay" <purpleclay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildGoModule: support Go workspaces (or introduce buildGoWorkspace?)
Date: Mon, 29 Dec 2025 07:52:26 +0000
Message-ID: <203039.c3695761820@nixpkgs.nixlore.dev>
In-Reply-To: <203039@nixpkgs.nixlore.dev>
References: <203039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/203039#issuecomment-3695761820
X-GitHub-Login: purpleclay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For anyone looking for a solution today, [go-overlay](https://github.com/purpleclay/go-overlay) provides `buildGoWorkspace` which supports Go workspaces.

```nix
{
  inputs.go-overlay.url = "github:purpleclay/go-overlay";

  outputs = { nixpkgs, go-overlay, ... }:
    let
      pkgs = import nixpkgs {
        system = "x86_64-linux";
        overlays = [ go-overlay.overlays.default ];
      };
    in {
      packages.default = pkgs.buildGoWorkspace {
        pname = "myapp";
        version = "1.0.0";
        src = ./.;
        go = pkgs.go-bin.latest;
        modules = ./govendor.toml;
        subPackages = [ "cmd/myapp" ];
      };
    };
}
```

It works by generating the `vendor/modules.txt` format that Go expects for workspace vendoring (with the `## workspace` header). Workspace dependencies are resolved from the source tree rather than the vendor directory.

Two modes are supported:
- **In-tree vendor**: use an existing `vendor/` directory from `go work vendor`
- **Manifest mode**: generate vendor from a `govendor.toml` manifest (run `govendor` in your workspace root)

Documentation: https://github.com/purpleclay/go-overlay#buildgoworkspace
