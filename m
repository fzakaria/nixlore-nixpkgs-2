From: "babbaj" <babbaj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cc wrapper passes incorrectly escaped arguments to clang
Date: Thu, 13 Apr 2023 15:49:57 +0000
Message-ID: <226034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/226034
X-GitHub-Login: babbaj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Attempting to pass an argument with a literal special character (including tab and newline) to clang will result in the clang receiving an incorrect string.

### Steps To Reproduce
```console
babbaj@nixos:~ ❌1 ❯ clang -DTEST="	"
clang-15: error: no such file or directory: '$-DTEST=t'
clang-15: error: no input files
```
### Expected behavior
There should be no error related to the "TEST" argument

### Additional context
This causes programs that uses [cimgui](https://github.com/cimgui/cimgui/blob/docking_inter/CMakeLists.txt#L47) to not compile with clang.
This problem does not affect gcc.

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
babbaj@nixos:~ ❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.2.10, NixOS, 23.05 (Stoat), 23.05.20230403.dirty`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - nixpkgs: `/etc/nixpkgs-link`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/226034
