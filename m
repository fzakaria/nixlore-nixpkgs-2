From: "stevalkr" <stevalkr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mold can't find libstdc++.so.6
Date: Wed, 23 Aug 2023 04:23:07 +0000
Message-ID: <250898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/250898
X-GitHub-Login: stevalkr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
mold can't find libstdc++.so.6 in latest `nixpkgs-unstable`

### Steps To Reproduce
Steps to reproduce the behavior:
1. $ `nix develop`
2. $ `g++ src/main.cpp -o run && ./run`
3. $ `ldd run` libstdc++.so.6 => /nix/store/4igdc32rmnijcra8y3r1h42987ghzag2-gcc-12.3.0-lib/lib/libstdc++.so.6
4. $ `g++ src/main.cpp -o run -fuse-ld=mold && ./run` cannot open shared object file
5. $ `ldd run` libstdc++.so.6 => not found

src/main.cpp:
```cpp
#include <iostream>
int main() {
  std::cout << "Nix" << std::endl;
}
```
flake.nix:
```nix
rec {
  description = "Cpp Environment";

  inputs = {
    nixpkgs.url = github:nixos/nixpkgs/nixpkgs-unstable;
  };

  outputs = { self, nixpkgs }:
  let
    system = "x86_64-linux";
    pkgs = nixpkgs.legacyPackages.${system};
  in
  {
    devShells.${system}.default =
      pkgs.mkShell
        {
          buildInputs = [
            pkgs.gcc
            pkgs.mold
          ];
        };
  };
}
```
flake.lock:
```json
{
  "nodes": {
    "nixpkgs": {
      "locked": {
        "lastModified": 1692557222,
        "narHash": "sha256-TCOtZaioLf/jTEgfa+nyg0Nwq5Uc610Z+OFV75yUgGw=",
        "owner": "nixos",
        "repo": "nixpkgs",
        "rev": "0b07d4957ee1bd7fd3bdfd12db5f361bd70175a6",
        "type": "github"
      },
      "original": {
        "owner": "nixos",
        "ref": "nixpkgs-unstable",
        "repo": "nixpkgs",
        "type": "github"
      }
    },
    "root": {
      "inputs": {
        "nixpkgs": "nixpkgs"
      }
    }
  },
  "root": "root",
  "version": 7
}
```
### Expected behavior
works like not using mold

### Screenshots
```console
bash-5.2$ ls
flake.lock  flake.nix  src
bash-5.2$ g++ src/main.cpp -o run && ./run 
Nix
bash-5.2$ ldd run 
	linux-vdso.so.1 (0x00007ffff7fc8000)
	libstdc++.so.6 => /nix/store/4igdc32rmnijcra8y3r1h42987ghzag2-gcc-12.3.0-lib/lib/libstdc++.so.6 (0x00007ffff7c00000)
	libm.so.6 => /nix/store/ibp4camsx1mlllwzh32yyqcq2r2xsy1a-glibc-2.37-8/lib/libm.so.6 (0x00007ffff7ee2000)
	libgcc_s.so.1 => /nix/store/4igdc32rmnijcra8y3r1h42987ghzag2-gcc-12.3.0-lib/lib/libgcc_s.so.1 (0x00007ffff7ec1000)
	libc.so.6 => /nix/store/ibp4camsx1mlllwzh32yyqcq2r2xsy1a-glibc-2.37-8/lib/libc.so.6 (0x00007ffff7a1a000)
	/nix/store/ibp4camsx1mlllwzh32yyqcq2r2xsy1a-glibc-2.37-8/lib/ld-linux-x86-64.so.2 => /nix/store/ibp4camsx1mlllwzh32yyqcq2r2xsy1a-glibc-2.37-8/lib64/ld-linux-x86-64.so.2 (0x00007ffff7fca000)
bash-5.2$ g++ src/main.cpp -o run -fuse-ld=mold && ./run 
./run: error while loading shared libraries: libstdc++.so.6: cannot open shared object file: No such file or directory
bash-5.2$ ldd run 
	linux-vdso.so.1 (0x00007ffff7fc8000)
	libstdc++.so.6 => not found
	libm.so.6 => /nix/store/ibp4camsx1mlllwzh32yyqcq2r2xsy1a-glibc-2.37-8/lib/libm.so.6 (0x00007ffff7ee2000)
	libgcc_s.so.1 => /nix/store/5cfwfnp4capzbjmkkrl7a6shvaghgj3h-xgcc-12.3.0-libgcc/lib/libgcc_s.so.1 (0x00007ffff7ec1000)
	libc.so.6 => /nix/store/ibp4camsx1mlllwzh32yyqcq2r2xsy1a-glibc-2.37-8/lib/libc.so.6 (0x00007ffff7cdb000)
	/nix/store/ibp4camsx1mlllwzh32yyqcq2r2xsy1a-glibc-2.37-8/lib/ld-linux-x86-64.so.2 => /nix/store/ibp4camsx1mlllwzh32yyqcq2r2xsy1a-glibc-2.37-8/lib64/ld-linux-x86-64.so.2 (0x00007ffff7fca000)
bash-5.2$ 
```
### Notify maintainers

@azahi @nitsky @paveloom

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
$ nix-shell -p nix-info --run "nix-info -m"
this path will be fetched (0.00 MiB download, 0.00 MiB unpacked):
  /nix/store/94x80fp2gyj14l6w4b8yn7kkgshifh2a-nix-info
copying path '/nix/store/94x80fp2gyj14l6w4b8yn7kkgshifh2a-nix-info' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 6.3.13_1, Void, noversion, nobuild`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.17.0`
 - nixpkgs: `/home/walker/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/250898
