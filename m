From: "hmenke" <hmenke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: lib.sourceFilesBySuffices creates empty directories
Date: Wed, 27 Jul 2022 15:27:37 +0000
Message-ID: <183110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/183110
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

`lib.sourceFilesBySuffices` creates empty directories.

### Steps To Reproduce

Consider the following directory layout:
```console
$ mkdir a b c d
$ touch a/a.md b/b.md c/c.xml d/d.c
$ tree
.
├── a
│   └── a.md
├── b
│   └── b.md
├── c
│   └── c.xml
├── d
│   └── d.c
└── default.nix

4 directories, 5 files
```
Now we create a Nix expression to only filter the Markdown files from the tree. For simplicity we just copy them to the output as is.
```console
$ cat <<'EOF' >default.nix
with import <nixpkgs> {};
stdenv.mkDerivation {
  name = "test";
  src = lib.sourceFilesBySuffices ./. [ ".md" ];
  buildCommand = ''
    cp -a $src $out
  '';
}
EOF
$ nix-build
this derivation will be built:
  /nix/store/5m4cwn1px709rmpam8ai2f2hs2amsjxb-test.drv
building '/nix/store/5m4cwn1px709rmpam8ai2f2hs2amsjxb-test.drv'...
/nix/store/d6ll57z090alnrwxr55nmm0kx9bq5xf3-test
$ tree result/
result/
├── a
│   └── a.md
├── b
│   └── b.md
├── c
└── d

4 directories, 2 files
```
Note how the output also contains the empty directories `c` and `d` even though they do not contain any matching files.

### Expected behavior

Only directories with matching files should be in the output.

### Screenshots

N/A

### Additional context

https://discourse.nixos.org/t/is-lib-cleansourcewith-the-best-way-to-get-all-markdown-files-in-a-directory/20529

### Notify maintainers

@edolstra

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

 - system: `"x86_64-linux"`
 - host os: `Linux 5.18.13, NixOS, 22.05 (Quokka), 22.05.20220724.d1ca40e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.1`
 - nixpkgs: `/etc/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/183110
