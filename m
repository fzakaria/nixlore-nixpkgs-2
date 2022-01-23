From: "Scott Worley" <scottworley@scottworley.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/tests/installer: Fix race in bcache test
Date: Sun, 23 Jan 2022 02:50:45 +0000
Message-ID: <156251.patch.b17b71e00651@nixpkgs.nixlore.dev>
In-Reply-To: <156251@nixpkgs.nixlore.dev>
References: <156251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156251/commits/b17b71e00651d2df83f62189709ae3a7d1b1df34
X-GitHub-Login: chkno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like "make-bcache" also registers the devices, so the separate
registration afterwords is unnecessary.

Previously, the separate registration right afterwords didn't cause
a problem, presumably because it won the race with make-bcache's
registration.  After 1640359f333d8af40bf1f3e7961943ea04c6d1a1 slightly
changed the timing of command execution in tests, the separate
registration often fails with the error message "device already
registered", stopping the test.
---
 nixos/tests/installer.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/nixos/tests/installer.nix b/nixos/tests/installer.nix
index cf00bcafe4f1..7c7eb004e550 100644
--- a/nixos/tests/installer.nix
+++ b/nixos/tests/installer.nix
@@ -671,8 +671,6 @@ in {
           "modprobe bcache",
           "udevadm settle",
           "make-bcache -B /dev/vda4 -C /dev/vda3",
-          "echo /dev/vda3 > /sys/fs/bcache/register",
-          "echo /dev/vda4 > /sys/fs/bcache/register",
           "udevadm settle",
           "mkfs.ext3 -L nixos /dev/bcache0",
           "mount LABEL=nixos /mnt",
