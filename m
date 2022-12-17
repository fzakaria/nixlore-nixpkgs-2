From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <v@cunat.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qemu: revert a pair of upstream commits on i686
Date: Sat, 17 Dec 2022 18:32:18 +0000
Message-ID: <206582.patch.07f24a5f58c4@nixpkgs.nixlore.dev>
In-Reply-To: <206582@nixpkgs.nixlore.dev>
References: <206582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206582/commits/07f24a5f58c46f54bed4189a6def1c9265ee51a5
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes nixosTests.* on i686.  I don't understand this, just tried:
https://github.com/NixOS/nixpkgs/pull/206163#issuecomment-1356355119
---
 pkgs/applications/virtualization/qemu/default.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/applications/virtualization/qemu/default.nix b/pkgs/applications/virtualization/qemu/default.nix
index e0c29518a729..87fb7a94deb7 100644
--- a/pkgs/applications/virtualization/qemu/default.nix
+++ b/pkgs/applications/virtualization/qemu/default.nix
@@ -112,6 +112,18 @@ stdenv.mkDerivation rec {
       revert = true;
     })
   ]
+  ++ lib.optionals stdenv.isi686 [
+    (fetchpatch {
+      url = "https://gitlab.com/qemu-project/qemu/-/commit/37656470f67398dd10101d7d940d660053f60ff5.diff";
+      sha256 = "sha256-JNldXdtKYbyH+ctT7EWru7wwQV2FjqfBbt5DTEUsmkY=";
+      revert = true;
+    })
+    (fetchpatch {
+      url = "https://gitlab.com/qemu-project/qemu/-/commit/62a44fddb24fec35a6baf7e2c52b0e935a5bfa90.diff";
+      sha256 = "sha256-psLSDpT+hv2rCrivOXQrXXr05qoWEn1Fsh8K7tBtfO0=";
+      revert = true;
+    })
+  ]
   ++ lib.optional nixosTestRunner ./force-uid0-on-9p.patch;
 
   postPatch = ''
