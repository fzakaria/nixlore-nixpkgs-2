From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: c++ not working in mkShell with spaces in paths
Date: Fri, 17 Jun 2022 01:16:45 +0000
Message-ID: <177952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/177952
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
A clear and concise description of what the bug is.

I am using `mkShell` and `c++`. I can't link my code when the code resides in a folder which has a space in the name. Maybe I'm missing something obvious...

### Steps To Reproduce
Steps to reproduce the behavior:
```
[aanderse@yokozuna:~]$ cd yes\ space/

[aanderse@yokozuna:~/yes space]$ cat flake.nix
{
  description = "example";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs?rev=1829c5b002d128c9c94f43d8b11c0added3863eb";
  };

  outputs = { self, nixpkgs }:
    let
      pkgs = import nixpkgs { system = "x86_64-linux"; };
    in
    {
      devShell.x86_64-linux = pkgs.mkShell {
        name = "example";
      };
    };
}

[aanderse@yokozuna:~/yes space]$ cat main.cpp 
#include <iostream>
int main(int argc, char *argv[])
{
  std::cout << "hello world" << std::endl;
  return 0;
}

[aanderse@yokozuna:~/yes space]$ nix develop

[aanderse@yokozuna:~/yes space]$ g++ main.cpp
/nix/store/cz52w8xf3i1d3xvzpzd9abf7rvpl9017-binutils-2.38/bin/ld: cannot find space/outputs/out/lib64: No such file or directory
/nix/store/cz52w8xf3i1d3xvzpzd9abf7rvpl9017-binutils-2.38/bin/ld: cannot find space/outputs/out/lib: No such file or directory
collect2: error: ld returned 1 exit status

[aanderse@yokozuna:~/yes space]$ echo $NIX_LDFLAGS 
-rpath /home/aanderse/yes space/outputs/out/lib64 -rpath /home/aanderse/yes space/outputs/out/lib

[aanderse@yokozuna:~/yes space]$ ls -l
total 15
-rw-r--r-- 1 aanderse aanderse 593 Jun 16 21:06 flake.lock
-rw-r--r-- 1 aanderse aanderse 335 Jun 16 21:07 flake.nix
-rw-r--r-- 1 aanderse aanderse 120 Jun 16 21:07 main.cpp
```
### Expected behavior
A clear and concise description of what you expected to happen.

I want to be able to compile `c++` code.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.43, NixOS, 22.05 (Quokka)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/177952
