From: "Vonfry" <Vonfry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos-rebuild failed with systemd-boot
Date: Sat, 18 Dec 2021 11:21:48 +0000
Message-ID: <151177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/151177
X-GitHub-Login: Vonfry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The system is *not* a fresh installed one. Before I reboot today, it can be rebuilt.

nixpkgs rev:
- previous: `6961edfe6be910db4f7cf5decfafcb29c89201e2`
- current: `928abb47df583359555891c00d20edcb42680e0a`

If rolling back to 11.30 which is possible on previous rev, the error is still existed.

Some configure with `boot.loader.systemd-boot.enable = true`.
Outputs:
```
building the system configuration...
Traceback (most recent call last):
  File "/nix/store/a6l3ajpr23rjw8xnsn38i6wp0829q83j-systemd-boot", line 278, in main
    write_entry(*gen, machine_id)
  File "/nix/store/a6l3ajpr23rjw8xnsn38i6wp0829q83j-systemd-boot", line 116, in write_entry
    kernel = copy_from_profile(profile, generation, specialisation, "kernel")
  File "/nix/store/a6l3ajpr23rjw8xnsn38i6wp0829q83j-systemd-boot", line 90, in copy_from_profile
    copy_if_not_exists(store_file_path, "/boot%s" % (efi_file_path))
  File "/nix/store/a6l3ajpr23rjw8xnsn38i6wp0829q83j-systemd-boot", line 25, in copy_if_not_exists
    shutil.copyfile(source, dest)
  File "/nix/store/5bh6rpya1ar6l49vrhx1rg58dsa42906-python3-3.9.6/lib/python3.9/shutil.py", line 264, in copyfile
    with open(src, 'rb') as fsrc, open(dst, 'wb') as fdst:
FileNotFoundError: [Errno 2] No such file or directory: '/nix/store/qqk6myrkksrwalgvc586d3v61xl8rrd5-user-environment/kernel'

During handling of the above exception, another exception occurred:

Traceback (most recent call last):
  File "/nix/store/a6l3ajpr23rjw8xnsn38i6wp0829q83j-systemd-boot", line 314, in <module>
    main()
  File "/nix/store/a6l3ajpr23rjw8xnsn38i6wp0829q83j-systemd-boot", line 284, in main
    print("ignoring profile '{}' in the list of boot entries because of the following error:\n{}".format(profile, e), file=sys.stderr)
UnboundLocalError: local variable 'profile' referenced before assignment
```
`...-user-environment.../kernel` is existed with `nixos-rebuild test --flake <path>` but it isn't existed in other `/nix/store/...-user-environment...`.

I have searched on google and discourse and the similar issues are caused with `boot.isContainer`. However, my issue is on a real machine and `boot.isContainer = false`.

The rebuild can work if I modify systemd-boot to grub as follows:
```
  boot.loader.grub.enable = true;
  boot.loader.grub.efiSupport = true;
  boot.loader.grub.device = "nodev";
```
### Steps To Reproduce
I have no idea how to reproduce.

### Metadata
Note: the infomation of channel is useless because of flakes.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.81, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4`
 - channels(root): `"emacs-overlay, home-manager-21.11, nixos-21.11.333823.96b4157790f, nixos-unstable-22.05pre334685.8a308775674, nixpkgs-unstable-22.05pre334669.f366af7a1b3"`
 - channels(vonfry): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/151177
