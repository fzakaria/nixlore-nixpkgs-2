From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xen_4_15: fix build
Date: Tue, 14 Mar 2023 20:57:33 +0000
Message-ID: <221216.patch.63c033e2a0dc@nixpkgs.nixlore.dev>
In-Reply-To: <221216@nixpkgs.nixlore.dev>
References: <221216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221216/commits/63c033e2a0dca7caa6a24a77fe56f8c6b1e63fc3
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/virtualization/xen/4.15.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/applications/virtualization/xen/4.15.nix b/pkgs/applications/virtualization/xen/4.15.nix
index 505bc313c43c..c5c02f7e9181 100644
--- a/pkgs/applications/virtualization/xen/4.15.nix
+++ b/pkgs/applications/virtualization/xen/4.15.nix
@@ -144,6 +144,9 @@ callPackage (import ./generic.nix (rec {
     # Fix build with GCC 10
     "-Wno-error=enum-conversion"
     "-Wno-error=zero-length-bounds"
+    # Fix build with GCC 12
+    # xentoollog_stubs.c:57: error: "Some_val" redefined [-Werror]
+    "-Wno-error"
   ];
 
   patches = with xsa; flatten [
