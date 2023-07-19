From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: llvmPackages_16: ueberzugpp segfaults on darwin
Date: Wed, 19 Jul 2023 10:47:18 +0000
Message-ID: <244319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/244319
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
`ueberzugpp` segfaults if compiled with Clang 15+ from Nixpkgs on Darwin:
```
$ result/bin/ueberzugpp
Segmentation fault: 11
```
The failure is not observed with Clang 15+ from Homebrew or Clang 14 from Nixpkgs, so I assume it's an issue here and not upstream.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Build `ueberzugpp` with `llvmPackages_16.stdenv` on Darwin
2. Run `ueberzugpp`

### Expected behavior
```
$ result/bin/ueberzugpp
Display images in the terminal
Usage: ueberzug [OPTIONS] [SUBCOMMAND]

Options:
  -h,--help                   Print this help message and exit
  -V,--version                Print version information.

Subcommands:
  layer                       Display images on the terminal.
  cmd                         Send a command to a running ueberzugpp instance.
  tmux                        Handle tmux hooks. Used internaly.
  query_windows               **UNUSED**, only present for backwards compatibility.
```
### Screenshots

### Additional context

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-darwin"`
 - host os: `Darwin 22.5.0, macOS 13.4.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.15.1`
 - channels(user): `"darwin, home-manager, nixpkgs, nur-packages"`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/Users/user/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/244319
