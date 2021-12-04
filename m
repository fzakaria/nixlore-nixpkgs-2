From: "sleirsgoevy" <sleirsgoevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: clang cannot find system headers when run in "-cc1" mode
Date: Sat, 04 Dec 2021 19:40:05 +0000
Message-ID: <148627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/148627
X-GitHub-Login: sleirsgoevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
`clang` command has two modes of operation, the GCC compatibility mode (default) and the native mode (enabled via `-cc1` switch), that have incompatible command-line syntaxes. The wrapper script fails to properly pass include paths (and probably other options) when `-cc1` is specified.

### Steps To Reproduce
Steps to reproduce the behavior:
1. `clang -cc1 -x c - -o test.o <<< "#include <emmintrin.h>"`

### Expected behavior
`emmintrin.h` is properly included from `/nix/store/...-clang-wrapper-.../resource-root/include/emmintrin.h`

### Additional context
GCC compatibility mode is implemented in clang by translating argument syntax into the native format and execve()'ing itself. You can lookup a native counterpart to a GCC flag by passing the flag to clang and stracing it run.

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.52, NixOS, 21.05.1970.11c662074e2 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.15`
 - channels(root): `"nixos-21.05.1970.11c662074e2"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

```
(the issue is still present on nixpkgs master)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/148627
