From: "beepingcities" <beepingcities@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos-option crashes when used to list every option in NixOS
Date: Sat, 05 Aug 2023 01:15:58 +0000
Message-ID: <247255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/247255
X-GitHub-Login: beepingcities
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
nixos-option throws errors constantly in the middle of standard output and if you run it recursively across the entire NixOS operating system, it will crash.

### Steps To Reproduce
Steps to reproduce the behavior:
1. run `nixos-option -r > file.txt 2> file2.txt


Expected behavior:
There would be no stack traces in the middle of standard output, and the program would not crash.

### Additional context
I switched from NixOS stable to NixOS unstable, if that matters.


@emilazy @tropf @zowoq

```console
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.42, NixOS, 23.11 (Tapir), 23.11pre509987.66aedfd0102`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.15.1`
 - channels(root): `"nixos-23.05-23.05, nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/247255
