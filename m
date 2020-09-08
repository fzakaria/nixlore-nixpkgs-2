From: "kampka" <kampka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Revert "nixos/raspberrypi-builder: fix cross using buildPackages"
Date: Tue, 08 Sep 2020 18:04:35 +0000
Message-ID: <97462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97462
X-GitHub-Login: kampka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

The reverted commit enforces buildPackages in the builder but neglects the fact that the builder is intended to run on the target system.  Because of that, the builder will fail when remotely building a  configuration eg. with nixops or nix-copy-closure.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/97462
base-commit: 61999845f8d67ca5534b0b262e7c82ff1cbf865b
