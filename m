From: "sjamaan" <sjamaan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Tinycc package does not get packages added to search paths
Date: Tue, 20 Jun 2023 07:04:36 +0000
Message-ID: <238713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/238713
X-GitHub-Login: sjamaan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

When compiling code that requires a library (for example libpng, libyaml, etc), `tcc` cannot find header files. When explicitly passing the path to the header file, the resulting binary

### Steps To Reproduce

First, create a test file. For example, with libyaml:
```c
#include <yaml.h>
int main(void) {}
```
Next, try compiling it from a shell with gcc (or clang, if you prefer):
```console
$ nix-shell -p gcc libyaml
$ gcc -lyaml test.c
$ ./a.out
```
Then, try compiling it from a shell with tinycc:
```console
$ nix-shell -p tinycc libyaml
$ tcc -lyaml test.c
tcc: error: library 'yaml' not found
$ tcc -L/nix/store/4bz3paqygh3gy4lqm0xpxxd2x0m22fig-libyaml-0.2.5/lib -lyaml test.c
test.c:1: error: include file 'yaml.h' not found
$ tcc -I/nix/store/4bz3paqygh3gy4lqm0xpxxd2x0m22fig-libyaml-0.2.5/include -L/nix/store/4bz3paqygh3gy4lqm0xpxxd2x0m22fig-libyaml-0.2.5/lib -lyaml test.c
$ ./a.out
./a.out: error while loading shared libraries: libyaml-0.so.2: cannot open shared object file: No such file or directory
```
### Expected behavior

Not having to supply explicit flags to make tcc find the library. In other words, tcc should work like gcc and clang work.

### Notify maintainers

@joachifm @AndersonTorres

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.31, NixOS, 23.05 (Stoat), 23.05.1139.572d2693045`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - channels(sjamaan): `""`
 - channels(root): `"nixos-23.05, nixos-hardware"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/238713
