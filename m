From: "SheetKey" <SheetKey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Octave Symbolic Package not working
Date: Wed, 16 Feb 2022 21:49:41 +0000
Message-ID: <160381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/160381
X-GitHub-Login: SheetKey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Installing the octave symbolic package and attempting to use it produces python related errors.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install the octave package
```(octave.withPackages (opkgs: with opkgs; [ symbolic ]))```
I tried having this command both my home manager `home.packages` and my configuration.nix packages. Both produced the same error.
2. Run octave
3. Enter commands
```
octave:1> pkg load symbolic
octave:2> syms x
```
### Additional context

The output running this command is
```
Symbolic pkg v2.9.0: Traceback (most recent call last):
  File "<stdin>", line 28, in <module>
AttributeError: '_PrintFunction' object has no attribute '__globals__'
Traceback (most recent call last):
  File "<stdin>", line 1, in <module>
  File "<stdin>", line 12, in octoutput_drv
  File "<stdin>", line 54, in octoutput
  File "<stdin>", line 55, in octoutput
AttributeError: module 'sympy' has no attribute 'compatibility'
Closing the Python communications link.

error: Python exception: AttributeError: '_PrintFunction' object has no attribute '__globals__'
    occurred in python_header import block.
    Try "sympref reset" and repeat your command?
    (consider filing an issue at https://github.com/cbm755/octsympy/issues)
error: called from
    pycall_sympy__ at line 191 column 5
    valid_sym_assumptions at line 38 column 10
    assumptions at line 82 column 7
    syms at line 97 column 13
```
I am using nixos version 21.11 and am on the unstable package branch, building my system from a flake.

### Notify maintainers
@KarlJoad

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```
[will@nixos ~]$ nix-shell -p nix-info --run "nix-info -m"
these 11 paths will be fetched (46.82 MiB download, 214.07 MiB unpacked):
  /nix/store/12z1nc5fmif2z7wian28n55j61acbmny-glibc-2.33-59-dev
  /nix/store/fh3cdchz3x43znd5sahi2fy0fz3pwqj9-expand-response-params
  /nix/store/gd7ihraqqpginv5cmhgk347nfn2iiqkj-bash-interactive-5.1-p8-dev
  /nix/store/gkzmfpb04ddb7phzj8g9sl6saxzprssg-gcc-wrapper-10.3.0
  /nix/store/h4iwyl9sq4myqdji0lbfb91gv44psvyl-gnumake-4.3
  /nix/store/hnnlhlsn0qbf166b88kr5kynq4dxal13-patchelf-0.13
  /nix/store/k8qjik2a44ljdx48lmin2byz77ssrngk-stdenv-linux
  /nix/store/mrqrvina0lfgrvdzfyri7sw9vxy6pyms-gcc-10.3.0
  /nix/store/rbqplhv2s539liymkvm3zbjj9lvgzpd5-binutils-2.35.2
  /nix/store/vafyy0lx82py8403bvkaki34i5bpin2n-linux-headers-5.14
  /nix/store/z3fj7lv606mcdllhg0q7d98lpgc7b21z-binutils-wrapper-2.35.2
copying path '/nix/store/gd7ihraqqpginv5cmhgk347nfn2iiqkj-bash-interactive-5.1-p8-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/fh3cdchz3x43znd5sahi2fy0fz3pwqj9-expand-response-params' from 'https://cache.nixos.org'...
copying path '/nix/store/h4iwyl9sq4myqdji0lbfb91gv44psvyl-gnumake-4.3' from 'https://cache.nixos.org'...
copying path '/nix/store/vafyy0lx82py8403bvkaki34i5bpin2n-linux-headers-5.14' from 'https://cache.nixos.org'...
copying path '/nix/store/hnnlhlsn0qbf166b88kr5kynq4dxal13-patchelf-0.13' from 'https://cache.nixos.org'...
copying path '/nix/store/rbqplhv2s539liymkvm3zbjj9lvgzpd5-binutils-2.35.2' from 'https://cache.nixos.org'...
copying path '/nix/store/12z1nc5fmif2z7wian28n55j61acbmny-glibc-2.33-59-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/mrqrvina0lfgrvdzfyri7sw9vxy6pyms-gcc-10.3.0' from 'https://cache.nixos.org'...
copying path '/nix/store/z3fj7lv606mcdllhg0q7d98lpgc7b21z-binutils-wrapper-2.35.2' from 'https://cache.nixos.org'...
copying path '/nix/store/gkzmfpb04ddb7phzj8g9sl6saxzprssg-gcc-wrapper-10.3.0' from 'https://cache.nixos.org'...
copying path '/nix/store/k8qjik2a44ljdx48lmin2byz77ssrngk-stdenv-linux' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.98, NixOS, 22.05 (Quokka)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.7.0pre20220127_558c4ee`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/160381
