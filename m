From: "unode" <unode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: opentyrian segfaults when built without debugging
Date: Sun, 14 Jun 2020 00:17:21 +0000
Message-ID: <90270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/90270
X-GitHub-Login: unode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**To Reproduce**
Steps to reproduce the behavior:
1. `nix-build -E 'with import <nixpkgs> {}; opentyrian' && ./result/bin/opentyrian`
2. Start a new game and get damaged - **game segfaults**
3. `nix-build -E 'with import <nixpkgs> {}; enableDebugging opentyrian' && ./result/bin/opentyrian`
4. Start a new game and get damaged - **game works normally**

**Expected behavior**
Default build settings should not cause the game to segfault.

**Additional context**
Disabling stripping on its own still leads to a segfault.

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.6.7, NixOS, 20.03.git.5b3dca9e321 (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.4`
 - channels(root): `"nixos-20.09pre217261.a2e06fc3423"`
 - nixpkgs: `/var/nixpkgs-channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/90270
