From: "LogicalOverflow" <LogicalOverflow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: llvmPackages_15: Building with `clang++` using `libcxx`/`-stdlib=libc++` fails
Date: Sat, 04 Feb 2023 10:46:32 +0000
Message-ID: <214524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/214524
X-GitHub-Login: LogicalOverflow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Using `-lc++` with `clang++` seems to be broken with `llvmPackages_15.clang` and `llvmPackages_15.libcxxClang`. It fails with `ld: cannot find l: No such file or directory`. https://github.com/NixOS/nixpkgs/issues/213144 also notes this.

### Steps To Reproduce

Running `clang++ -stdlib=libc++ main.cpp` yields `-/nix/store/r2b9k28c6aghczpqfvh71y9xavm7rr68-binutils-2.39/bin/ld: cannot find l: No such file or directory`. The `main.cpp` contains just an empty `main()` and I am using this flake's devShell:
```nix
{
  description = "Test";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";
  };

  outputs = { self, nixpkgs }: let
    lib = nixpkgs.lib;
    pkgs = nixpkgs.legacyPackages.x86_64-linux;
    llvmPkgs = pkgs.llvmPackages_15;
  in {
    devShells.x86_64-linux.default = pkgs.mkShell {
      packages = [
        llvmPkgs.clang

        llvmPkgs.libcxx
        llvmPkgs.libcxxabi
      ];
    };
  };
}
```
The same also occurs when using a shell with only `llvmPkgs.libcxxClang` and when trying to use `libcxx` inside a nix build.

I am pretty sure that this is caused by `lib/libc++.so` in `llvmPackages_15.libcxx` containing `INPUT(libc++.so.1 -l)` instead of `INPUT(libc++.so.1 -lc++abi)` (which it does for `llvmPackages_14.libcxx`). I don't know yet, what the root cause for that is or how to fix that.

### Notify maintainers

@rrbutani @Ericson2314 @sternenseemann @lovek323 @dtzWill @primeos

(So it shows up in the tracking issue https://github.com/NixOS/nixpkgs/issues/213033)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/214524
