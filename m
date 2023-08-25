From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Tracking issue: `nixos-enter` critical usability issues
Date: Fri, 25 Aug 2023 15:42:13 +0000
Message-ID: <251395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/251395
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is an issue to track `nixos-enter` critical usability issues as `nixos-enter` is the "critical recovery" porcelain tool we do have now.

### Interacting with the nix-daemon

This is not possible as a user because the socket will refuse any connection in the Nix store.

### Running `nix-shell` as root

This can fail with an error that it is not possible to run `/nix/store/$hash-bash-interactive-blabla/bin/bash` with a ENOENT perror.

### `/etc/resolv.conf` is broken if the underlying system uses `systemd-resolved`

Well, self-descriptive, the static setup of `/etc`, will set a symlink to `/run/systemd/resolved` something, making the whole
thing impossible to use.


(Personal) Wishlist:

- `nixos-recovery --root /mnt --add-generation $system_closure`: would run `nix-env -p ... --set` + `$system_closure/bin/stc boot`
- `wormhole receive | nixos-recovery --root /mnt --add-generation -` (would receive a NAR serialization?)
- `nixos-recovery verify-bootability --root /mnt`, extracts hardware-configuration, compares UUIDs, checks things like LUKS unlocking or not for rootfs.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/251395
