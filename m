From: "dblsaiko" <dblsaiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos-rebuild test leaves around result link with a flake configuration
Date: Sat, 23 Apr 2022 19:47:04 +0000
Message-ID: <170000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/170000
X-GitHub-Login: dblsaiko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Running `nixos-rebuild test` leaves a result symlink in the current directory. According to the man page, this is only supposed to happen with `nixos-rebuild build` and `build-vm`. However, it looks like for the flake builder, it only [doesn't place the result link into the current directory for nixos-rebuild switch and boot](https://github.com/NixOS/nixpkgs/blob/204366af6ddce48b873ad5b293fc61285e29a065/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh#L255).

### Steps To Reproduce
Steps to reproduce the behavior:
1. Have a flake system configuration
2. Run `nixos-rebuild test`
3. See result symlink in current directory

### Expected behavior
No result symlink is left around in the current directory.

### Notify maintainers

@thiagokokada

### Metadata
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.111, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.5.0pre20211206_d1aaa7e`
 - nixpkgs: `/etc/nix/inputs/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/170000
