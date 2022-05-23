From: "chivay" <chivay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: honggfuzz: hfuzz-clang generates broken executables
Date: Mon, 23 May 2022 13:43:44 +0000
Message-ID: <174118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/174118
X-GitHub-Login: chivay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Binaries built with `hfuzz-clang` fail during startup with `ERROR: UndefinedBehaviorSanitizer failed to allocate 0x0 (0) bytes of SetAlternateSignalStack`. `hfuzz-gcc` works correctly.
Seems to be related to: https://gcc.gnu.org/bugzilla/show_bug.cgi?id=100114

### Steps To Reproduce
Steps to reproduce the behavior:
1. `nix shell nixpkgs#honggfuzz`
2. `echo "int main() { return 0; }" > test.c`
3.  `hfuzz-clang test.c -o test`
4. `./test`

```
==2252345==ERROR: UndefinedBehaviorSanitizer failed to allocate 0x0 (0) bytes of SetAlternateSignalStack (error code: 22)
==2252345==Process memory map follows:
[...]
==2252345==End of process memory map.
==2252345==Sanitizer CHECK failed: /build/compiler-rt-11.1.0.src/lib/sanitizer_common/sanitizer_common.cpp:54 ((0 && "unable to mmap")) != (0) (0, 0)
```
### Expected behavior
Compiled binary should execute normally.

### Notify maintainers

@cpu

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.17.7, NixOS, 22.05 (Quokka)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.1`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/174118
