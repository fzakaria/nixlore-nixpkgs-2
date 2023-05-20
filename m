From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 31/42] libcap: backport 2.69 security fixes
Date: Sat, 20 May 2023 16:32:17 +0000
Message-ID: <233045.patch.bcec00b485e3@nixpkgs.nixlore.dev>
In-Reply-To: <233045@nixpkgs.nixlore.dev>
References: <233045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233045/commits/bcec00b485e31b6ee67b1ee701f35d4fb6090a14
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://www.x41-dsec.de/static/reports/X41-libcap-Code-Review-2023-OSTIF-Final-Report.pdf

Fixes: CVE-2023-2602, CVE-2023-2603
---
 pkgs/os-specific/linux/libcap/default.nix | 16 +++++++++++++++-
 1 file changed, 15 insertions(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/libcap/default.nix b/pkgs/os-specific/linux/libcap/default.nix
index 75ba8710449d..24543e6d694c 100644
--- a/pkgs/os-specific/linux/libcap/default.nix
+++ b/pkgs/os-specific/linux/libcap/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, lib, buildPackages, fetchurl, attr, runtimeShell
+{ stdenv, lib, buildPackages, fetchurl, fetchpatch, attr, runtimeShell
 , usePam ? !isStatic, pam ? null
 , isStatic ? stdenv.hostPlatform.isStatic
 }:
@@ -14,6 +14,20 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-FcQO3tswA9cKKD/lh6NrfRnIs7VU4z+GEpwFmku0ZrI=";
   };
 
+  patches = [
+    # https://www.x41-dsec.de/static/reports/X41-libcap-Code-Review-2023-OSTIF-Final-Report.pdf
+    (fetchpatch {
+      name = "CVE-2023-2602.patch";
+      url = "https://git.kernel.org/pub/scm/libs/libcap/libcap.git/patch/?id=bc6b36682f188020ee4770fae1d41bde5b2c97bb";
+      hash = "sha256-wV2rTzuwrPhl2Q9ytEB/VV2LXXz2urJC1YCDAm9LPcs=";
+    })
+    (fetchpatch {
+      name = "CVE-2023-2603.patch";
+      url = "https://git.kernel.org/pub/scm/libs/libcap/libcap.git/patch/?id=422bec25ae4a1ab03fd4d6f728695ed279173b18";
+      hash = "sha256-3n5ubap+FtxNwmXc8I7+ceq2gz2sb9zoMTHeL5MP1zw=";
+    })
+  ];
+
   outputs = [ "out" "dev" "lib" "man" "doc" ]
     ++ lib.optional usePam "pam";
 
