From: "purpleclay" <purpleclay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Make vendorSha256 or vendorHash optional in buildGoModule
Date: Mon, 29 Dec 2025 08:05:15 +0000
Message-ID: <186910.c3695784282@nixpkgs.nixlore.dev>
In-Reply-To: <186910@nixpkgs.nixlore.dev>
References: <186910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/186910#issuecomment-3695784282
X-GitHub-Login: purpleclay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For anyone looking for an alternative that doesn't require `vendorHash` at all, [go-overlay](https://github.com/purpleclay/go-overlay) provides `buildGoApplication` which uses a manifest-based approach instead.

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
      packages.default = pkgs.buildGoApplication {
        pname = "myapp";
        version = "1.0.0";
        src = ./.;
        go = pkgs.go-bin.fromGoMod ./go.mod;
        modules = ./govendor.toml;
      };
    };
}
```

Run `govendor` to generate the manifest, which captures NAR hashes for each dependency. No more guessing hashes or running builds twice to get the correct value.

It also supports in-tree vendor mode if you prefer committing your `vendor/` directory.

Documentation: https://github.com/purpleclay/go-overlay#buildgoapplication

Keep up the great work! A massive Nix convert.
