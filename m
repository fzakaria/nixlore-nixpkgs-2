From: "JulienMalka" <JulienMalka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] nixos/clevis: init & support for zfs, bcachefs and luks
Date: Tue, 26 Sep 2023 23:46:29 +0000
Message-ID: <257525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257525
X-GitHub-Login: JulienMalka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

Work done with equal contribution from @camillemndn. This work has been founded as part of an [NGI Assure](https://www.assure.ngi.eu/) grant from NLNet.

This PR adds support for unattended decryption of encrypted boot device using Clevis and Tang. In this first PR, we add:
- A module for Tang alongside its NixOS test
- A module for Clevis that centralizes the devices that should be unlocked at boot using Clevis and their respective secret file
- Tentative implementations for zfs, bcachefs and luks with implementations for initrd with and without systemd stage1 (bcachefs systemd stage 1 has not been done, waiting on https://github.com/NixOS/nixpkgs/pull/249556)
- A set of tests for these implementations using Tang-binded secrets

Remaining to do before merging this PR: 
- [x] A NixOS manual page
- [x] Write tests for TPM2-binded secrets
- [x] Compute the exact closures for the tests and drop the `includeBuildDependencies` option
- [x] Test on more real hardware (only luks has been tested on real hardware)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/257525
base-commit: bea9ec6d4ae820ee21bb1f8c37fd073678423180
