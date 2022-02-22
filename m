From: "Linus Heckemann" <git@sphalerite.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qemu: add patch for fixing IO errors
Date: Tue, 22 Feb 2022 10:08:51 +0000
Message-ID: <161345.patch.7be1a6b18b33@nixpkgs.nixlore.dev>
In-Reply-To: <161345@nixpkgs.nixlore.dev>
References: <161345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161345/commits/7be1a6b18b3323471ea6bddbf17dd1c78e4898c6
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is only for 21.11, as unstable has qemu 6.2.0 which already
includes this fix.
---
 pkgs/applications/virtualization/qemu/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/applications/virtualization/qemu/default.nix b/pkgs/applications/virtualization/qemu/default.nix
index 352c0c442d98..753e4253f5a7 100644
--- a/pkgs/applications/virtualization/qemu/default.nix
+++ b/pkgs/applications/virtualization/qemu/default.nix
@@ -125,6 +125,13 @@ stdenv.mkDerivation rec {
       url = "https://gitlab.com/qemu-project/qemu/-/commit/118d527f2e4baec5fe8060b22a6212468b8e4d3f.patch";
       sha256 = "sha256-ox+JSpc0pqd3bMi5Ot7ljQyk70SX8g+BLufR06mZPps=";
     })
+    (fetchpatch {
+      # (mostly?) fixes I/O errors in VMs, particularly when using zvols as storage.
+      # See https://gitlab.com/qemu-project/qemu/-/issues/649
+      name = "fix-io-errors.patch";
+      url = "https://gitlab.com/qemu-project/qemu/-/commit/cc071629539dc1f303175a7e2d4ab854c0a8b20f.patch";
+      sha256 = "sha256-xom9fVYodRVaqMC01dCV4D48Afk+nLhxncX1YWMXkk8=";
+    })
   ] ++ lib.optional nixosTestRunner ./force-uid0-on-9p.patch
     ++ lib.optionals stdenv.hostPlatform.isMusl [
     ./sigrtminmax.patch
