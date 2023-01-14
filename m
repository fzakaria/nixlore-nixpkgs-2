From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: pkgsMusl.perl536Packages.POSIXstrftimeCompiler
Date: Sat, 14 Jan 2023 19:36:17 +0000
Message-ID: <210749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/210749
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

1. At nixpkgs repo, run:
    -  `nix build .#pkgsMusl.perl536Packages.POSIXstrftimeCompiler`

Note: This is a Musl specific issue. (Glibc builds fine.)

### Build log
Logs: https://gist.github.com/superherointj/358fafaf6686b8c2de6e23a74a6ee0dd

### Additional context
* Tried adding `tzdata` but no success. According to upstream issue:
  - https://github.com/kazeburo/POSIX-strftime-Compiler/issues/8

* POSIXstrftimeCompiler's Nix package source:
  - https://github.com/NixOS/nixpkgs/blob/master/pkgs/top-level/perl-packages.nix#L20595

### Notify maintainers
@sgo 

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.3, NixOS, 23.05 (Stoat), 23.05.20230112.f1a0801`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.12.0`
 - channels(root): `""`
 - channels(intj): `""`
 - nixpkgs: `/nix/store/87qrpc72s4nb5ljgbskqnlfz1haq733b-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/210749
