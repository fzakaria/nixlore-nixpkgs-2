From: "Pierre Bourdon" <delroth@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vulnix: cherry-pick pyyaml 6.x "compatibility" patch
Date: Wed, 02 Feb 2022 13:19:00 +0000
Message-ID: <157845.patch.014b595862be@nixpkgs.nixlore.dev>
In-Reply-To: <157845@nixpkgs.nixlore.dev>
References: <157845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157845/commits/014b595862be0993766f22f214317f8ec625cf5b
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Already submitted and applied upstream, just not released yet.
---
 pkgs/tools/security/vulnix/default.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/tools/security/vulnix/default.nix b/pkgs/tools/security/vulnix/default.nix
index 037adda92eb6..94416b80dcea 100644
--- a/pkgs/tools/security/vulnix/default.nix
+++ b/pkgs/tools/security/vulnix/default.nix
@@ -1,4 +1,5 @@
 { lib
+, fetchpatch
 , python3Packages
 , nix
 , ronn
@@ -13,6 +14,14 @@ python3Packages.buildPythonApplication rec {
     sha256 = "1d5mqpc4g1wkqcwxp8m9k130i3ii3q7n1n4b1fyb5wijidmyn3xv";
   };
 
+  patches = [
+    (fetchpatch {
+      name = "allow-pyyaml-6.patch";
+      url = "https://github.com/flyingcircusio/vulnix/commit/a42372c7ed65a8bc4831871a5821b22a8345ba26.patch";
+      sha256 = "sha256-aBrZNI2k1qv5EkOIjfH3qzjYnwF5LLNod+msoSPzegI=";
+    })
+  ];
+
   outputs = [ "out" "doc" "man" ];
   nativeBuildInputs = [ ronn ];
 
