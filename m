From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: networkd - applying links requires restart systemd-udev-trigger.service
Date: Thu, 24 Mar 2022 23:38:45 +0000
Message-ID: <165714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/165714
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Oof, just lost some time to this.

1. Switched to networkd.
2. Add link to rename interface.
3. Debug for an hour, even though it was right.

On a whim I just started restarting everything I could find. Restarting `systemd-udevd` didn't do it, but restarting `systemd-udev-trigger.service` did.

Maybe we could do that automatically?

This is on latest nixos-unstable: `commit 1ec61dd4167f04be8d05c45780818826132eea0d (nixos/nixos-unstable)`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/165714
