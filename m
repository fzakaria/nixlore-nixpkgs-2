From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Revert "gnome.gnome-boxes: add qemu to path"
Date: Tue, 27 Sep 2022 10:10:12 +0000
Message-ID: <193161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193161
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Boxes insert the absolute path of `qemu-system-x86_64` program as found on `PATH` into the `<emulator>` element of the libvirt
config. But if we add qemu to `PATH` using a wrapper, the saved path will point directly to a store path, which will break when the store path is garbage collected.

Let’s drop it again so that qemu can be picked up from the environment using a more stable path such as `/run/libvirt/nix-emulators/qemu-system-x86_64` introduced by the `virtualisation.libvirtd.enable = true;` NixOS option.

This reverts commit ba1ecbea398cd28341c422f3a15e09a54fecfbd9, essentially re-applying 120337053f4d28b34dab9a07efa1cd2d85c6e869.

Fixes: https://github.com/NixOS/nixpkgs/issues/57931

---
GitHub: https://github.com/NixOS/nixpkgs/pull/193161
base-commit: 316c19b2b551c7230c089748cac68c8fbb5ad9d7
