From: =?utf-8?q?Robert_Sch=C3=BCtz?= <dev@schuetz-co.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] subversion19: mark as insecure
Date: Sun, 25 Apr 2021 07:58:54 +0000
Message-ID: <120580.patch.d720c1001e9f@nixpkgs.nixlore.dev>
In-Reply-To: <120580@nixpkgs.nixlore.dev>
References: <120580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120580/commits/d720c1001e9fa9409799d62198126462f70f8038
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/version-management/subversion/default.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/version-management/subversion/default.nix b/pkgs/applications/version-management/subversion/default.nix
index c045c9378836..275a196231c5 100644
--- a/pkgs/applications/version-management/subversion/default.nix
+++ b/pkgs/applications/version-management/subversion/default.nix
@@ -17,7 +17,7 @@ assert javahlBindings -> jdk != null && perl != null;
 
 let
 
-  common = { version, sha256, extraBuildInputs ? [ ] }: stdenv.mkDerivation (rec {
+  common = { version, sha256, extraBuildInputs ? [ ], knownVulnerabilities ? [ ] }: stdenv.mkDerivation (rec {
     inherit version;
     pname = "subversion";
 
@@ -101,6 +101,7 @@ let
       homepage = "http://subversion.apache.org/";
       maintainers = with maintainers; [ eelco lovek323 ];
       platforms = platforms.linux ++ platforms.darwin;
+      inherit knownVulnerabilities;
     };
 
   } // stdenv.lib.optionalAttrs stdenv.isDarwin {
@@ -114,6 +115,9 @@ in {
   subversion19 = common {
     version = "1.9.12";
     sha256 = "15z33gdnfiqblm5515020wfdwnp2837r3hnparava6m2fgyiafiw";
+    knownVulnerabilities = [
+      "https://subversion.apache.org/security/CVE-2020-17525-advisory.txt"
+    ];
   };
 
   subversion_1_10 = common {
