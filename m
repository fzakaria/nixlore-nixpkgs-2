From: "diktomat" <diktomat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `/etc/fish/nixos-env-preinit.fish` is run after fish-internal `config.fish`, destroying `$fish_function_path`
Date: Sat, 25 Feb 2023 19:06:12 +0000
Message-ID: <218306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/218306
X-GitHub-Login: diktomat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
`/etc/fish/nixos-env-preinit.fish` uses a temporary `$fish_function_path`, as *"This happens before $__fish_datadir/config.fish sets fish_function_path, so it is currently unset."* (comment in file). However, it is actually run *after* `$__fish_datadir/config.fish` (= `/nix/store/jv695hxb7dvn971mxjrfxzmf6sppsvgs-fish-3.6.0/share/fish/config.fish`), so it leaves an empty function path behind, leading to errors on startup.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install Fish using `programs.fish.enable = true;` in home-manager and nix-darwin configs.
2. `fish --help` (or any other fish cmd, including just starting it) errors not finding functions.
3. `echo $fish_function_path` inside fish is empty.

### Expected behavior
`/etc/fish/nixos-env-preinit.fish` should be run before `$__fish_datadir/config.fish`, as it's *pre*init.

### Additional context
Complete flake: https://gist.github.com/d12bb/f4ac5936eb4ab0184f2eb3e1fbe6973c

### Notify maintainers

@cole-h @winterqt @rapenne-s

### Metadata

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-darwin"`
 - host os: `Darwin 22.2.0, macOS 13.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.13.2`
 - channels(root): `""`
 - nixpkgs: `/nix/store/x9inhkqzamikrzjx808xkdilnwxfymai-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/218306
