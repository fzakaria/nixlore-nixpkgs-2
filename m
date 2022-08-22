From: "intelfx" <intelfx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos.containerTarball images are created with trailing garbage, confusing `tar --ignore-zeros` (e. g. `machinectl import-tar`)
Date: Mon, 22 Aug 2022 02:24:10 +0000
Message-ID: <187816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/187816
X-GitHub-Login: intelfx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

[nixos.containerTarball.x86_64-linux](https://hydra.nixos.org/job/nixos/release-22.05/nixos.containerTarball.x86_64-linux) images produce errors when extracted with `tar --ignore-zeros` (as `systemd-importd` does, cf. https://github.com/systemd/systemd/commit/e4ec78206c67d6a88f004d10fe3b566d1373878f).

### Steps To Reproduce
Steps to reproduce the behavior:

1. Go to https://hydra.nixos.org/build/188075138 (which is the last `nixos.containerTarball.x86_64-linux` build at the time of reporting)
2. Click on the link to download [nixos-system-x86_64-linux.tar.xz](https://hydra.nixos.org/build/188075138/download/1/nixos-system-x86_64-linux.tar.xz)
3. Download the tarball, verify SHA-256 (which is `a5cb7e645c6d282ae917730800d834dbd0934ceee17d8799a12b81dbdfe82907` at the time of reporting)
4. Attempt to extract the tarball with GNU tar using a `tar -x --ignore-zeros` or a variation thereof, OR run `machinectl import-tar`
5. Observe a non-zero `tar` exit code

### Expected behavior

The tarball is expected to extract cleanly.

### Example output

```
$ curl -fLOJ 'https://hydra.nixos.org/build/188075138/download/1/nixos-system-x86_64-linux.tar.xz'
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100  111M  100  111M    0     0  6264k      0  0:00:18  0:00:18 --:--:-- 7059k

$ sha256sum nixos-system-x86_64-linux.tar.xz
a5cb7e645c6d282ae917730800d834dbd0934ceee17d8799a12b81dbdfe82907  nixos-system-x86_64-linux.tar.xz

$ btrfs sub create out
Create subvolume './out'

# tar -xaf nixos-system-x86_64-linux.tar.xz --ignore-zeros -C out; echo $?
tar: Skipping to next header
tar: Exiting with failure status due to previous errors
2
```

### Additional context

- systemd commit adding conflicting behavior: https://github.com/systemd/systemd/commit/e4ec78206c67d6a88f004d10fe3b566d1373878f
- systemd bug report that caused the behavior change: https://github.com/systemd/systemd/issues/16605
- in NixOS, `pixz` is apparently used to compress tarballs: https://github.com/NixOS/nixpkgs/blob/2a052ab688762a1616038c5c6e7f3ee5a2375083/nixos/lib/make-system-tarball.nix#L25
- the root cause seems to be that that `pixz` silently appends an "index" to the uncompressed input: https://github.com/vasi/pixz/issues/65#issuecomment-214884740
- the probable fix is to call `pixz -t`

### Notify maintainers

N/A, hydra job page does not list maintainers

### Metadata

N/A, not on a Nix system

---
GitHub: https://github.com/NixOS/nixpkgs/issues/187816
