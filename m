From: "micaplush" <micaplush@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixosTest: allow tests to customize partition layout
Date: Fri, 17 Jun 2022 03:36:23 +0000
Message-ID: <177963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/177963
X-GitHub-Login: micaplush
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would like to write integration tests with `nixosTest` that use different partition layouts in test VMs than the standard ext4-on-disk. My main motivation for that is being able to test systems with an ephemeral rootfs (AKA "erase your darlings"-type systems) with a filesystem/partition layout that's faithful to production.

The filesystem mounted at `/nix` would remain un-overridable since it's imperative to the way `nixosTest` works (afaict). But the filesystem setup script in the initrd could be overridden. I've hacked up a quick patch for this at https://github.com/T0astBread/nixpkgs/commit/c53891fa6594f653e2fc4e097c4c1f8e8244d88d, if that sounds approximately good to you I can open a proper PR.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/177963
