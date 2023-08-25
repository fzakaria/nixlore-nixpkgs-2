From: "magneticflux-" <magneticflux-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Fish does not include `config.environment.variables` in non-login shells
Date: Fri, 25 Aug 2023 13:00:51 +0000
Message-ID: <251362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/251362
X-GitHub-Login: magneticflux-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When spawning a non-login shell `fish -c "status"` AND `programs.fish.useBabelfish = false;` (the default), attributes in `config.environment.variables` are not set. I discovered this with `nix-ld`, but any environment variables work.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Set environment variables with `config.environment.variables = { FOO = "bar"; };`
2. Print the values from a new non-login shell with `fish -c "echo \$FOO"`

### Expected behavior
Environment variables should be added to all shells, login or not, regardless of whether `babelfish` is used.

### Notify maintainers

Maintainers: @cole-h @rapenne-s @winterqt 
Possibly relevant change: @kevingriffin 

### Metadata

```console
❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.4.11, NixOS, 23.11 (Tapir), 23.11pre517472.b85ed9dcbf18`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.17.0`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/251362
