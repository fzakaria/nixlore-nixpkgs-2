From: "attilaolah" <attilaolah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: clang -std=c++11 does not find C++ headers
Date: Wed, 20 Sep 2023 20:36:33 +0000
Message-ID: <256360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/256360
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Given an example `hello_world.cc` file like this:
```cc
#include <iostream>

auto main() -> int {
    std::cout << "Hello, World!" << std::endl;
    return EXIT_SUCCESS;
}
```
`clang` fails to compile it with the command:
```sh
clang -std=c++11 -c hello_world.cc
```
The `clang` installed by the underlying system (Arch) has no trouble compiling this file.

And yes, there is `clang++` for C++ files, but Bazel only invokes `clang` (or `CC` for that matter), and running Bazel with `CC=clang` seems to fail whenever it encounters a C++ compilation unit that uses the standard library, which is pretty much all of them.

### Steps To Reproduce

1. Create the `hello_world.cc` from above.
2. Run `clang -std=c++11 -c hello_world.cc`

### Expected behavior

There should be no errors and a 0 exit status, with a `hello_world.o` file generated.

### Additional context

I have Arch linux as my base system which runs the Nix systemd service, with `clang` installed via `home-manager`.

### Notify maintainers

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
this path will be fetched (0.00 MiB download, 0.00 MiB unpacked):
  /nix/store/bysc0bn22cdwy1wzrn0n3rdid07d9cla-nix-info
copying path '/nix/store/bysc0bn22cdwy1wzrn0n3rdid07d9cla-nix-info' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 6.5.3-arch1-1, Arch Linux, noversion, rolling`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.17.0`
 - nixpkgs: `/home/atl/.nix-defexpr/channels/nixpkgs`
 ```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/256360
