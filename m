From: "tejing1" <tejing1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Man caches updating after the tiniest changes due to `nixos-version` implementation
Date: Mon, 09 Jan 2023 06:48:57 +0000
Message-ID: <209835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/209835
X-GitHub-Login: tejing1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Man caches are updated unnecessarily, taking an annoying amount of time during rebuilds.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Be using a flake config
1. Set `documentation.man.generateCaches = true;` (or `programs.fish.enable = true;` which sets the same option indirectly)
2. Set `system.configurationRevision = mkIf (self ? rev) self.rev;`
3. Commit and rebuild
4. Add a comment in your config
5. Commit and rebuild, and note the man caches being regenerated, despite absolutely nothing of any consequence changing.

### Expected behavior
I would expect the system path not to need to be rebuilt for such a minor change, given that man caches take nontrivial work to generate.

### Additional context
This is clearly because `nixos-version` is created with the `system.configurationRevision` baked into the script itself. It could be fixed by placing the changing information in a fixed location under `/run/current-system` and having the `nixos-version` command read that file to get the data to return.

### Metadata
```console
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.81, NixOS, 22.11 (Raccoon), 22.11.20221208.04a75b2`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.0`
 - nixpkgs: `/etc/nix/path/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/209835
