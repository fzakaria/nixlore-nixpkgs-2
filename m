From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `systemd-networkd-wait-online` with `networking.useNetworkd` broken as of systemd 253.6
Date: Mon, 07 Aug 2023 00:09:53 +0000
Message-ID: <247608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/247608
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/blob/48fecd04896121f8af12ff33754ef251d4ae6318/nixos/modules/tasks/network-interfaces-systemd.nix#L62-L70

This configuration has worked fine until https://github.com/systemd/systemd/commit/2f96a29c2c55bdd67cdd8e0b0cfd6971968e4bca, which now makes it so wait-online will indefinitely hang if no managed interfaces are configured that have `RequiredForOnline` set, which our default configuration for `networking.useNetworkd` does not.

@NixOS/systemd (specifically @ElvishJerricco, as the original author of the above configuration), how do we want to handle this?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/247608
