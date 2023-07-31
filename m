From: "Yureka" <yuka@yuka.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hedgedoc: apply patch for CVE-2023-38487
Date: Mon, 31 Jul 2023 00:39:59 +0000
Message-ID: <246274.patch.70b9e70f892b@nixpkgs.nixlore.dev>
In-Reply-To: <246274@nixpkgs.nixlore.dev>
References: <246274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246274/commits/70b9e70f892b40af889e2ba8e7fc3c1668126bcf
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updating to 1.9.8+ requires entirely reworking the packaging because it no
longer uses Yarn 1.x lockfiles.
Instead we just apply the patch.
---
 pkgs/servers/web-apps/hedgedoc/default.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/servers/web-apps/hedgedoc/default.nix b/pkgs/servers/web-apps/hedgedoc/default.nix
index d2b57a96e702..8e41a3b9ddd2 100644
--- a/pkgs/servers/web-apps/hedgedoc/default.nix
+++ b/pkgs/servers/web-apps/hedgedoc/default.nix
@@ -1,6 +1,7 @@
 { lib
 , stdenv
 , fetchzip
+, fetchpatch
 , makeWrapper
 , which
 , nodejs
@@ -22,6 +23,14 @@ mkYarnPackage rec {
     hash = "sha256-tPkhnnKDS5TICsW66YCOy7xWFj5usLyDMbYMYQ3Euoc=";
   };
 
+  patches = [
+    # https://github.com/hedgedoc/hedgedoc/security/advisories/GHSA-7494-7hcf-vxpg
+    (fetchpatch {
+      url = "https://github.com/hedgedoc/hedgedoc/commit/cd26aaa86ec58b6480c8a5efb017622fdc945b52.diff";
+      hash = "sha256-IhX074rp+Ffols92d2qbbVt2vBzGTxlysH1eYeIJCq4=";
+    })
+  ];
+
   nativeBuildInputs = [ which makeWrapper ];
   extraBuildInputs = [ python3 ];
 
