From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cannot nixos-rebuild switch due to cpio segfault
Date: Tue, 03 Nov 2020 12:49:51 +0000
Message-ID: <102624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/102624
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
A clear and concise description of what the bug is.

I upgraded my server to nixos 20.09, but the `nixos-rebuild switch` command fails:
```
Traceback (most recent call last):
  File "/nix/store/pgp9z69lscx5vamw0hgn59hb20imsd3s-systemd-boot-builder.py", line 258, in <module>
    main()
  File "/nix/store/pgp9z69lscx5vamw0hgn59hb20imsd3s-systemd-boot-builder.py", line 227, in main
    write_entry(*gen, machine_id)
  File "/nix/store/pgp9z69lscx5vamw0hgn59hb20imsd3s-systemd-boot-builder.py", line 95, in write_entry
    subprocess.check_call([append_initrd_secrets, "/boot%s" % (initrd)])
  File "/nix/store/z65l1jqvxa58zzwwa3bvglb6asj4y8cv-python3-3.8.5/lib/python3.8/subprocess.py", line 364, in check_call
    raise CalledProcessError(retcode, cmd)
subprocess.CalledProcessError: Command '['/nix/store/sssbfdn7m1r5kmnbimiigkj3x222sd3l-append-initrd-secrets/bin/append-initrd-secrets', '/boot/efi/nixos/256xb92fcn9nbmg7w7hliiwjqm
4irmbh-initrd-linux-5.4.68-initrd.efi']' died with <Signals.SIGSEGV: 11>.
warning: error(s) occurred while switching to the new configuration
```
The segfault comes from the cpio command: just executing `cpio` or `cpio --help` is enough to produce a segmentation fault. The weird thing is that the cpio that is installed system-wide is different from the cpio used in the `append-initrd-secrets` script, and my guess is that it segfaults due to a glibc mismatch:

- The runpath from the cpio inside the `append-initrd-secrets` script: `Library runpath:[/nix/store/xg6ilb9g9zhi2zg1dpi4zcp288rhnvns-glibc-2.30/lib]`
- The runpath from the systemd-wide cpio: `Library runpath:[/nix/store/9df65igwjmf2wbw0gbrrgair6piqjgmi-glibc-2.31/lib]`

**To Reproduce**
Steps to reproduce the behavior:

I'm not sure how to reproduce it :-/

**Expected behavior**
A clear and concise description of what you expected to happen.

No segfault from the cpio used in the `append-initrd-secrets` script

**Additional context**
Add any other context about the problem here.

**Notify maintainers**

@shlevy by `git blame`? Although I'm not sure this is an append-initrd-secrets issue, but more of an unfortunate consequence of something far more sinister.

**Metadata**

 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.72-hardened, NixOS, 20.09.1500.edb26126d98 (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.3.7`
 - channels(root): `"home-manager-20.09, nixos-20.09.1500.edb26126d98, nixpkgs-unstable-21.03pre250049.4b30d5601da"`
 - channels(minijackson): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/102624
