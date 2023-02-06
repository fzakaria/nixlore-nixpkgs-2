From: "SharzyL" <SharzyL@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Unable to access clang tools in clangStdenv
Date: Mon, 06 Feb 2023 14:36:19 +0000
Message-ID: <214945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/214945
X-GitHub-Login: SharzyL
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When working with `clangStdenv` (note that `stdenv` for darwin uses clang), the binaries of clang tools are provided in the path of `clang-unwrapped`. However, these binaries are unwrapped and cannot properly resolve system header paths.

If we want to use the wrapped one, they are provided in the package `clang-tools`. But even if we add `clang-tools` to `nativeBuildInputs`, we still get the unwrapped version, since the path of `clang-tools` is placed after `clang-unwrapped` in `PATH`. Is there a clean way to access unwrapped clang tools?

### Steps To Reproduce
Enter the following nix shell:
```nix
with import <nixpkgs> {};
(mkShell.override {stdenv = clangStdenv;}) {
  nativeBuildInpus = [ clang-tools ];
  shellHook = ''
    which clang-tidy
  '';
}
```
It shows
```
/nix/store/5jinmjv3rhgw97qiq62lvhppy4lsm680-clang-11.1.0/bin/clang-tidy
```
which means `clang-tidy` is the unwrapped version.

### Expected behavior
There should be a clean way to access the wrapped clang tools.

### Additional context
A possible solution is to remove the clang-tool binaries from unwrapped clang. Or any better solution?

### Notify maintainers
@Ericson2314 @sternenseemann @dtzWill @primeos

### Metadata
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.6, NixOS, 23.05 (Stoat), 23.05pre-git`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.12.0`
 - channels(root): `""`
 - channels(sharzy): `""`
 - nixpkgs: `/nix/store/ld350gbq2w5654yw4q95kxhxp4569zi6-source`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/214945
