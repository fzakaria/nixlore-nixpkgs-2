From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/etc: skip resolv.conf in nixos-enter chroot
Date: Mon, 02 Jan 2023 00:48:44 +0000
Message-ID: <208694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208694
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nixos-enter [sets up](https://github.com/NixOS/nixpkgs/blob/41b390e0b3605b1709bf9d4407c4f14174a9f5bc/nixos/modules/installer/tools/nixos-enter.sh#L88) /etc/resolv.conf as a bind mount from the host system, so trying to activate a system that sets
`environment.etc."resolv.conf"` (e.g. with systemd-resolved enabled) results in an unhelpful warning.

Skip linking /etc/resolv.conf if we're in a nixos-enter environment, as determined by the [IN_NIXOS_ENTER](https://github.com/NixOS/nixpkgs/blob/41b390e0b3605b1709bf9d4407c4f14174a9f5bc/nixos/modules/installer/tools/nixos-enter.sh#L101) environment variable (its first use in nixpkgs!).

Make the warnings more helpful, indicating which file we failed to link.

Unlink temporary files manually in case of failure.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/208694
base-commit: 41b390e0b3605b1709bf9d4407c4f14174a9f5bc
