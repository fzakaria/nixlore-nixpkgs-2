From: "gracicot" <gracicot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Address sanitizer is missing a library on Darwin arm64
Date: Thu, 04 Aug 2022 14:50:30 +0000
Message-ID: <185141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/185141
X-GitHub-Login: gracicot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
A clear and concise description of what the bug is.

GCC cannot compile an executable with address sanitizer enabled. It fails with the following error:
```
ld: library not found for -lasan
collect2: error: ld returned 1 exit status
```
### Steps To Reproduce
Steps to reproduce the behavior:
1. Have this nix shell:
```
{
    pkgs   ? import <nixpkgs> {},
    stdenv ? pkgs.stdenv
}:
pkgs.mkShell {
  buildInputs = with pkgs; [
    gcc11
  ];
}
```
3. Have a file named `test.cpp` containing the following: `int main() {}`
4. Compile the file with `g++ -fsanitize=address test.cpp`

### Expected behavior

It should compile with the address sanitizer enabled, and `-lasan` should work on the linker

### Additional context

My system is Darwin arm64
```console
 - system: `"aarch64-darwin"`
 - host os: `Darwin 21.5.0, macOS 12.4`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.9.1`
 - channels(grc): `""`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/185141
