From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ocamlPackages.ocaml: build fails on aarch64-apple-darwin
Date: Fri, 05 Nov 2021 19:55:54 +0000
Message-ID: <144785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/144785
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Building OCaml 4.12.0 fails on aarch64-apple-darwin (Apple Silicon). It fails most of the way through the build process. According to the build output, it runs the following:
```console
> clang -c -O2 -fno-strict-aliasing -fwrapv -Wall -Wdeclaration-after-statement -fno-common -g  -D_FILE_OFFSET_BITS=64 -D_REENTRANT -DCAML_NAME_SPACE   -DCAMLDLLIMPORT= -DNATIVE_CODE -DTARGET_arm64 -DMODEL_default -DSYS_macosx   -o codefrag.n.o codefrag.c
> aarch64-apple-darwin-clang -c -Wno-trigraphs -DSYS_macosx -I../runtime -DMODEL_default -o arm64.o arm64.S
/nix/store/wbwcrf1g7ywmmw2lllc26r0zcdvassiq-bash-5.1-p8/bin/bash: line 1: aarch64-apple-darwin-clang: command not found
```
I checked the `nix log` of ocaml on my x86_64-apple-darwin machine, here's the corresponding commands there:
```console
> clang -c -O2 -fno-strict-aliasing -fwrapv -Wall -Wdeclaration-after-statement -fno-common -g  -D_FILE_OFFSET_BITS=64 -D_REENTRANT -DCAML_NAME_SPACE   -DCAMLDLLIMPORT= -DNATIVE_CODE -DTARGET_amd64 -DMODEL_default -DSYS_macosx   -o codefrag.n.o codefrag.c
> clang -arch x86_64 -Wno-trigraphs -c -DSYS_macosx -I../runtime -DMODEL_default -o amd64.o amd64.S
```
So the x86-64 build runs `clang -arch x86_64` as its assembler, but the aarch64 build runs `aarch64-apple-darwin-clang` instead, which doesn't exist. One might assume `clang -arch aarch64` would have worked.

Running `nix-shell -A ocaml '<nixpkgs>' --run env` on both machines shows that the only reference to `AS` on the x86-64 machine is the line `AS=as`, but on the aarch64 machine it also has a `preConfigure` hook has an interesting definition:

https://github.com/NixOS/nixpkgs/blob/6f6f476bd68225f7e6d079c0cb996363e91c282c/pkgs/development/compilers/ocaml/generic.nix#L79-L82

Of course, the build log shows `aarch64-apple-darwin-clang` is being invoked, not `cc`, and the x86-64 version isn't running `as` either, so I don't know how this leads to the attempted invocation of `aarch64-apple-darwin-clang`.

This preConfigure hook change was added in https://github.com/NixOS/nixpkgs/pull/114525, and I would assume it worked at that point, so I don't know why it's broken now.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install Nix on an aarch64-apple-darwin machine
2. Update to current nixpkgs-unstable
3. Run `nix-build -A ocaml '<nixpkgs>'`

### Expected behavior
It should build correctly

### Notify maintainers
@bobrik

### Metadata
```console
 ❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-darwin"`
 - host os: `Darwin 21.1.0, macOS 12.0.1`
 - multi-user?: `yes`
 - sandbox: `relaxed`
 - version: `nix-env (Nix) 2.4pre-rc1`
 - channels(lily): `"darwin, home-manager"`
 - channels(root): `"nixpkgs-21.11pre327990.4789953e5c1"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: ocamlPackages.ocaml
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/144785
