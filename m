From: "artemislena" <artemislena@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Memory locking in `services.chrony`
Date: Thu, 23 Mar 2023 00:02:31 +0000
Message-ID: <222629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/222629
X-GitHub-Login: artemislena
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
T.: `services.chrony` currently always adds the `-m` flaga the `chronyd` command in the systemd service. This has some advantages apparently (accordinga some man pages we read), but'f using Graphene's hardened_malloc as malloc implementation, 't simply crashes when that flag's passed.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Use hardened_malloc (`environment.memoryAllocator.provider = "graphene-hardened";`
2. Enable Chrony (`services.chrony.enable`)
3. `nixos-rebuild switch; systemctl status chronyd.service`

### Expected behavior
Chrony shouldn't crash. Maybe only use `-m` 'f `config.environment.memoryAllocator.provider != "graphene-hardened"`? Or just make't optional entirely (e.g. via `services.chrony.extraFlags`)?

### Additional context
A fix's adding `systemd.services.chronyd.InaccessiblePaths = "/etc/ld-nix.so.preload";` in the config, but that means chrony's gonna use the default libc malloc.

### Notify maintainers
@fpletz @thoughtpolice 

### Metadata
```console
# Example system; occurs on all systems w the corresponding config
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-linux"`
 - host os: `Linux 6.1.19-hardened1, NixOS, 23.05 (Stoat), 23.05pre466020.60c1d71f2ba`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/222629
