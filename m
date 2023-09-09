From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] poppler: add patch for CVE-2023-34872
Date: Sat, 09 Sep 2023 11:57:58 +0000
Message-ID: <254229.patch.4714fd5d27a7@nixpkgs.nixlore.dev>
In-Reply-To: <254229@nixpkgs.nixlore.dev>
References: <254229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254229/commits/4714fd5d27a7b81fe5f0441bdf1e30808aba8a5a
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/poppler/default.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/development/libraries/poppler/default.nix b/pkgs/development/libraries/poppler/default.nix
index d99e5150678e..cc7e75f89399 100644
--- a/pkgs/development/libraries/poppler/default.nix
+++ b/pkgs/development/libraries/poppler/default.nix
@@ -2,6 +2,7 @@
 , stdenv
 , fetchurl
 , fetchFromGitLab
+, fetchpatch
 , cairo
 , cmake
 , pcre
@@ -56,6 +57,14 @@ stdenv.mkDerivation (finalAttrs: rec {
     hash = "sha256-MxXdonD+KzXPH0HSdZSMOWUvqGO5DeB2b2spPZpVj8k=";
   };
 
+  patches = [
+    (fetchpatch {
+      name = "CVE-2023-34872.patch";
+      url = "https://gitlab.freedesktop.org/poppler/poppler/-/commit/591235c8b6c65a2eee88991b9ae73490fd9afdfe.patch";
+      hash = "sha256-4dceVcfn1bFjL14iuyr7fG35WGkigRFjT/qpeiC1PDk=";
+    })
+  ];
+
   nativeBuildInputs = [
     cmake
     ninja
