From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: CMake incorrect absolute include/lib paths tracking issue
Date: Tue, 02 Nov 2021 00:47:51 +0000
Message-ID: <144170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/144170
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are various issues where `cmake` does not work with nix store paths given as `prefix`es, generating invalid paths into `pkg-config` `.pc` files and others.

This issue is to track such cases and their workarounds, so that we can ideally find a general solution, and to figure out whether it's the cmake usage in the upstream packages that's wrong, or something else.

If you find such a case, please post here.

The wrong paths look like this:

```sh
NIX_PATH=nixpkgs=. nix-shell -p libyamlcpp -p pkg-config --run 'pkg-config --cflags yaml-cpp'
```
```
-I/nix/store/bq106wng1cqk8r4y1y7yh5h7cz49jxpv-libyaml-cpp-0.7.0//nix/store/bq106wng1cqk8r4y1y7yh5h7cz49jxpv-libyaml-cpp-0.7.0/include
```

Note the concatenation of a store path `/nix/store/bq106wng1cqk8r4y1y7yh5h7cz49jxpv-libyaml-cpp-0.7.0/` and the same store path again, and then `/include`.

## Cases

Include/library paths:

* `hhvm`: https://github.com/NixOS/nixpkgs/commit/029c3f917edbe4a53fdd17cd797ca6ff9e8a7615
* `srt`: #71669
* `exiv2`: #81091

`.cmake` paths (see https://github.com/NixOS/nixpkgs/issues/144170#issuecomment-960302417):

* [`bpp-seq`](https://github.com/NixOS/nixpkgs/blob/38f6e71ab59afc39fa97e8ac7ca35cb4c916f868/pkgs/development/libraries/science/biology/bpp-seq/default.nix#L22-L28)
* [`bpp-core`](https://github.com/NixOS/nixpkgs/blob/38f6e71ab59afc39fa97e8ac7ca35cb4c916f868/pkgs/development/libraries/science/biology/bpp-core/default.nix#L19-L25)
* [`bpp-phyl`](https://github.com/NixOS/nixpkgs/blob/38f6e71ab59afc39fa97e8ac7ca35cb4c916f868/pkgs/development/libraries/science/biology/bpp-phyl/default.nix#L23-L24)
* [`bpp-popgen`](https://github.com/NixOS/nixpkgs/blob/38f6e71ab59afc39fa97e8ac7ca35cb4c916f868/pkgs/development/libraries/science/biology/bpp-popgen/default.nix#L22-L28)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/144170
