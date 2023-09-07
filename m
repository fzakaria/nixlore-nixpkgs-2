From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nomad_1_2, nomad_1_3: mark knownVulnerabilities CVE-2023-3072 & CVE-2023-3300
Date: Thu, 07 Sep 2023 20:14:48 +0000
Message-ID: <253903.patch.7caeebc18632@nixpkgs.nixlore.dev>
In-Reply-To: <253903@nixpkgs.nixlore.dev>
References: <253903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253903/commits/7caeebc18632e792807487fb826f457a1b1ce2a0
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/cluster/nomad/default.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/cluster/nomad/default.nix b/pkgs/applications/networking/cluster/nomad/default.nix
index b96cea9b1c53..4de614e14513 100644
--- a/pkgs/applications/networking/cluster/nomad/default.nix
+++ b/pkgs/applications/networking/cluster/nomad/default.nix
@@ -42,7 +42,7 @@ let
         platforms = platforms.unix;
         license = licenses.mpl20;
         maintainers = with maintainers; [ rushmorem pradeepchhetri endocrimes maxeaubrey techknowlogick ];
-      };
+      } // (attrs'.meta or {});
     } // attrs');
 in
 rec {
@@ -59,6 +59,10 @@ rec {
     version = "1.2.16";
     sha256 = "sha256-fhfUpcG91EgIzJ4mCS7geyIJyTSHS2e8t4yYiI3PqpQ=";
     vendorSha256 = "sha256-kwCDsGFw+25Mimgt/cTK/Z2H7Qh5n4rjr3kIBvjcPL8=";
+    meta.knownVulnerabilities = [
+      "CVE-2023-3072"
+      "CVE-2023-3300"
+    ];
   };
 
   nomad_1_3 = generic {
@@ -66,6 +70,10 @@ rec {
     version = "1.3.9";
     sha256 = "sha256-xfoIzLDG/OfqAPQqeLvQZ11uESWFNyOyLP6Imi+S96w=";
     vendorSha256 = "sha256-kW0goicoM1lM1NEHPTfozg2EKR1daf33UxT/mVabyfY=";
+    meta.knownVulnerabilities = [
+      "CVE-2023-3072"
+      "CVE-2023-3300"
+    ];
   };
 
   nomad_1_4 = generic {
