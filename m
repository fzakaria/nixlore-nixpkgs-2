From: "rpearce" <rpearce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixpkgs.cargo-watch fails to compile on macOS Catalina
Date: Mon, 26 Apr 2021 02:16:22 +0000
Message-ID: <120688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/120688
X-GitHub-Login: rpearce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Trying to install `nixpkgs.cargo-watch` on macOS Catalina 10.15.7 fails with
```
   Compiling cargo-watch v7.6.1 (/private/tmp/nix-build-cargo-watch-7.6.1.drv-1/source)
error: linking with `/nix/store/2pb1r2zgw6yiabv4v3d4j66d3vwgdd5q-clang-wrapper-7.1.0/bin/cc` failed: exit code: 1
  |
  = note: "/nix/store/2pb1r2zgw6yiabv4v3d4j66d3vwgdd5q-clang-wrapper-7.1.0/bin/cc" "-m64" "-arch" "x86_64" "-L" "/nix/store/akm781c35gr7mb14g5h0kqlk3cvyzmij-rustc-1.51.0/lib/rustlib/x86_64-apple-darwin/lib" "/private/tmp/nix-build-cargo-watch-7.6.1.drv-1/source/target/x86_64-apple-darwin/release/deps/cargo_watch.cargo_watch.6wybs3h6-cgu.0.rcgu.o" "-o" "/private/tmp/nix-build-cargo-watch-7.6.1.drv-1/source/target/x86_64-apple-darwin/release/deps/cargo_watch" "-Wl,-dead_strip" "-nodefaultlibs" "-L" "/private/tmp/nix-build-cargo-watch-7.6.1.drv-1/source/target/x86_64-apple-darwin/release/deps" "-L" "/private/tmp/nix-build-cargo-watch-7.6.1.drv-1/source/target/release/deps" "-L" "/nix/store/akm781c35gr7mb14g5h0kqlk3cvyzmij-rustc-1.51.0/lib/rustlib/x86_64-apple-darwin/lib" "/nix/store/akm781c35gr7mb14g5h0kqlk3cvyzmij-rustc-1.51.0/lib/rustlib/x86_64-apple-darwin/lib/libcompiler_builtins-94ac56476cd78265.rlib" "-framework" "CoreServices" "-framework" "CoreServices" "-liconv" "-lSystem" "-lresolv" "-lc" "-lm"
  = note: ld: library not found for -liconv
          clang-7: error: linker command failed with exit code 1 (use -v to see invocation)
```
This looks very similar to https://github.com/NixOS/nixpkgs/pull/117559 and https://github.com/NixOS/nixpkgs/issues/36140...

**To Reproduce**

Option 1: `nix-env -i cargo-watch`

Option 2: try to build and then `nix develop` this flake on macOS Catalina
```nix
{
  description = "testing123";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/master";
    flake-utils = {
      url = "github:numtide/flake-utils";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    rust-overlay = {
      url = "github:oxalica/rust-overlay";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs = { flake-utils, nixpkgs, rust-overlay, self }:
    flake-utils.lib.eachDefaultSystem (system:
      let
        overlays = [ (import rust-overlay) ];
        pkgs = import nixpkgs { inherit system overlays; };
        rust = pkgs.rust-bin.stable.latest.default;

      in rec {
        # start dummy stuff
        packages = flake-utils.lib.flattenTree { hello = pkgs.hello; };
        defaultPackage = packages.hello;
        apps.hello = flake-utils.lib.mkApp { drv = packages.hello; };
        defaultApp = apps.hello;
        # end dummy stuff

        devShell = pkgs.mkShell {
          buildInputs = [ pkgs.cargo-watch ];
          nativeBuildInputs = [ rust ];
        };
      }
    );
}
```
**Notify maintainers**
@xrelkd @ivan

**Metadata**

Result of `nix-shell -p nix-info --run "nix-info -m"`
```
 - system: `"x86_64-darwin"`
 - host os: `Darwin 19.6.0, macOS 10.15.7`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.4pre20210317_8a5203d`
 - channels(<user>): `"home-manager, nixpkgs-21.05pre278688.c0e88185200"`
 - nixpkgs: `/Users/<user>/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/120688
