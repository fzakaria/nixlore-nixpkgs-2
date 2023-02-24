From: "patwid" <patwid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nfs: declare request-key.conf as text
Date: Fri, 24 Feb 2023 13:08:36 +0000
Message-ID: <218019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218019
X-GitHub-Login: patwid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this allows to properly merge the request-key.conf with other modules declaring their own

e.g. this allows the usage of both nfs and cifs with the workaround documented here:
https://github.com/NixOS/nixpkgs/issues/34638#issuecomment-524688091

without this change, using both nfs and cifs shares with the above workaroung, we end up with the following error:
```
error: The option `environment.etc."request-key.conf".source' has conflicting definition values:
       - In `/nix/store/3sjyxv7vn9qh90ab4pz79w8cd0bgks6s-source/nixos/modules/system/etc/etc.nix': <derivation etc-request-key.conf>
       - In `/nix/store/3sjyxv7vn9qh90ab4pz79w8cd0bgks6s-source/nixos/modules/tasks/filesystems/nfs.nix': <derivation request-key.conf>
       Use `lib.mkForce value` or `lib.mkDefault value` to change the priority on any of these definitions.
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/218019
base-commit: 5f0293c27e45168b58a2bf5b7f254a3a494f72fc
