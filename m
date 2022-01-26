From: "mfsch" <mfsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: NixOS update fails with empty `/etc/dbus-1/system.conf`
Date: Wed, 26 Jan 2022 19:33:43 +0000
Message-ID: <156894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/156894
X-GitHub-Login: mfsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Updating from `e84444b14cc` to `604c44137d9` hangs on my system when trying to switch to the new configuration. Booting into this configuration also causes issues with D-Bus not starting correctly.

It appears that the D-Bus configuration files are not created correctly:

```console
~ » ls -hl /nix/var/nix/profiles/system-571-link/etc/dbus-1/
total 20K
-r--r--r-- 1 root root 7.3K Dec 31  1969 session.conf
-r--r--r-- 1 root root 9.1K Dec 31  1969 system.conf
~ » ls -hl /nix/var/nix/profiles/system-572-link/etc/dbus-1/
total 0
-r--r--r-- 1 root root 0 Dec 31  1969 session.conf
-r--r--r-- 1 root root 0 Dec 31  1969 system.conf
```

I’m not sure if this is specific to my configuration (NixOS 21.11 on HP Elite Dragonfly Gen 1).

### Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.16, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.16`
 - channels(mfsch): `"nixpkgs-22.05pre343620.38bb3aeed96"`
 - channels(root): `"nixos-21.11.335443.e84444b14cc"`
 - nixpkgs: `/home/mfsch/.nix-defexpr/channels/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/156894
