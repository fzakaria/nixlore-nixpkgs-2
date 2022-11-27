From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ntfs3g: Patch arbitrary code execution
Date: Sun, 27 Nov 2022 01:41:11 +0000
Message-ID: <203169.patch.06e12833249a@nixpkgs.nixlore.dev>
In-Reply-To: <203169@nixpkgs.nixlore.dev>
References: <203169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203169/commits/06e12833249a289d73e0b9dc1df10a40ff133bc3
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes: CVE-2022-40284
---
 pkgs/tools/filesystems/ntfs-3g/default.nix | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/filesystems/ntfs-3g/default.nix b/pkgs/tools/filesystems/ntfs-3g/default.nix
index fe0ae20f557b..4c804a79d5f3 100644
--- a/pkgs/tools/filesystems/ntfs-3g/default.nix
+++ b/pkgs/tools/filesystems/ntfs-3g/default.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, fetchFromGitHub, autoreconfHook, pkg-config
+{ lib, stdenv, fetchFromGitHub, fetchpatch, autoreconfHook, pkg-config
 , gettext, mount, libuuid, kmod, macfuse-stubs, DiskArbitration
 , crypto ? false, libgcrypt, gnutls
 }:
@@ -28,6 +28,16 @@ stdenv.mkDerivation rec {
     # https://github.com/tuxera/ntfs-3g/pull/39
     ./autoconf-sbin-helpers.patch
     ./consistent-sbindir-usage.patch
+    (fetchpatch {
+      name = "CVE-2022-40284-1.patch";
+      url = "https://github.com/tuxera/ntfs-3g/commit/18bfc676119a1188e8135287b8327b0760ba44a1.patch";
+      hash = "sha256-CxM1kHYqQ1Dbwj0VEUtqEnWrB9aQy/O65FHWtcznwDQ=";
+    })
+    (fetchpatch {
+      name = "CVE-2022-40284-2.patch";
+      url = "https://github.com/tuxera/ntfs-3g/commit/76c3a799a97fbcedeeeca57f598be508ae2a1656.patch";
+      hash = "sha256-riGev/z++VQdFkwdMYfBwJa3F8WR6yGDUf2SIsb1kD4=";
+    })
   ];
 
   configureFlags = [
