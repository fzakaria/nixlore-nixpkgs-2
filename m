From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bees: fix build by pinning linuxHeaders_5_19
Date: Fri, 11 Nov 2022 07:44:08 +0000
Message-ID: <200655.patch.6f5cc850face@nixpkgs.nixlore.dev>
In-Reply-To: <200655@nixpkgs.nixlore.dev>
References: <200655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200655/commits/6f5cc850face71d7c5ffcb3dd6073bcbdb7e0cd5
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without the change build fails as:

    ...-linux-headers-6.0/include/linux/fiemap.h:37:30:
      error: flexible array member 'fiemap::fm_extents' not at end of 'struct crucible::Fiemap'
       37 |         struct fiemap_extent fm_extents[]; /* array of mapped extents (out) */
          |                              ^~~~~~~~~~

Upstream ported to the new version but did not release compatible
version yet. As patch backport is a bit convoluted let's wait
for a new release and pin to previous linuxHeaders_5_19 version.

ZHF: https://github.com/NixOS/nixpkgs/issues/199919
---
 pkgs/tools/filesystems/bees/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/tools/filesystems/bees/default.nix b/pkgs/tools/filesystems/bees/default.nix
index 0837762fa443..75b8feeccdb2 100644
--- a/pkgs/tools/filesystems/bees/default.nix
+++ b/pkgs/tools/filesystems/bees/default.nix
@@ -5,6 +5,7 @@
 , bash
 , btrfs-progs
 , coreutils
+, linuxHeaders_5_19
 , python3Packages
 , util-linux
 , nixosTests
@@ -24,6 +25,10 @@ let
     };
 
     buildInputs = [
+      # Works around build failure for flexible array members.
+      # Can be removed after 0.7.3 release where it was fixed upstream.
+      linuxHeaders_5_19
+
       btrfs-progs # for btrfs/ioctl.h
       util-linux # for uuid.h
     ];
