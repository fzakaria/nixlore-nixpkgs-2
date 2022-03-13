From: "cyounkins" <cyounkins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: When booting old generation, nix-env --list-generations has wrong "current"
Date: Sun, 13 Mar 2022 00:40:29 +0000
Message-ID: <163936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/163936
X-GitHub-Login: cyounkins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
After selecting an older generation in the bootloader, listing system generations still indicates the latest generation as the current one.

### Steps To Reproduce
Select an old generation in the bootloader. The booted system has an older kernel. The last generation is marked as "current".

```console
# uname -a
Linux nixos-unstable 5.10.47 #1-NixOS SMP Wed Jun 30 13:04:24 UTC 2021 x86_64 GNU/Linux
# nix-env --list-generations --profile /nix/var/nix/profiles/system
   1   2021-07-10 22:14:08
   2   2021-07-10 22:17:42
   3   2021-07-10 22:20:26
   4   2021-07-11 06:07:44
   5   2022-03-12 23:46:43   (current)
```

Reboot into the default newest generation. See the newer kernel but same output from `--list-generations`.

```console
# uname -a
Linux nixos-unstable 5.15.27 #1-NixOS SMP Tue Mar 8 18:12:55 UTC 2022 x86_64 GNU/Linux
# nix-env --list-generations --profile /nix/var/nix/profiles/system
   1   2021-07-10 22:14:08
   2   2021-07-10 22:17:42
   3   2021-07-10 22:20:26
   4   2021-07-11 06:07:44
   5   2022-03-12 23:46:43   (current)
```

### Expected behavior
I expect the booted, active generation to be marked as current.

### Additional context
You can do `--switch-generation` and it will change "current", but obviously the kernel isn't reloaded.

If I add `nmap` to `pkgs` in `/etc/nixos/configuration.nix` and `nixos-rebuild switch`, I get generation 6. If I `--switch-generation 5`, "current" changes but `nmap` still exists in the path, even after re-logging. If I then boot generation 5 from the bootloader, `nmap` is not available.

It seems to me that `--switch-generation` and `--list-generations` are unusable on system generations.

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.27, NixOS, 22.05 (Quokka)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.7.0`
 - channels(root): `"nixos-22.05pre359917.fcd48a5a069"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/163936
