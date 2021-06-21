From: "blaggacao" <blaggacao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixosTest: Force system.nixos.revision constant
Date: Mon, 21 Jun 2021 04:30:44 +0000
Message-ID: <127628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127628
X-GitHub-Login: blaggacao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


nixos tests are blended with other system configurations, hence
their settings must be either enforced or defaulted.

This particular setting is set via lib.nixosSystem as
`system.nixos.revision = final.mkIf (self ? rev) self.rev;` which would
mean that without this change no flake generated nixos could be blended
with nixos testing.

This setting was made previously constant in 
169c6b4b1478a3a0c823c99ea39d4082f76a2708 in order to avoid pointless
rebuilds of the testing VMs, but was set without enforcing it.

---

//cc @roberth this is a fixup for 169c6b4b1478a3a0c823c99ea39d4082f76a2708


See for example: https://github.com/divnix/digga/runs/2871922228#step:5:55

---
GitHub: https://github.com/NixOS/nixpkgs/pull/127628
base-commit: 3be5e9248e23f5dbf0863c9fc6a0f2cbe1ef3484
