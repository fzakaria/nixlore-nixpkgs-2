From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] re2c: add some key reverse dependencies to passthru.tests
Date: Sat, 16 Apr 2022 13:43:44 +0000
Message-ID: <168921.patch.977f14fab122@nixpkgs.nixlore.dev>
In-Reply-To: <168921@nixpkgs.nixlore.dev>
References: <168921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168921/commits/977f14fab1227bea9f7272cbbbba9f563d102f7a
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/parsing/re2c/default.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/development/tools/parsing/re2c/default.nix b/pkgs/development/tools/parsing/re2c/default.nix
index 41ec653a409b..02be14908e43 100644
--- a/pkgs/development/tools/parsing/re2c/default.nix
+++ b/pkgs/development/tools/parsing/re2c/default.nix
@@ -4,6 +4,11 @@
 , autoreconfHook
 , nix-update-script
 , python3
+
+# for passthru.tests
+, ninja
+, php
+, spamassassin
 }:
 
 stdenv.mkDerivation rec {
@@ -33,6 +38,9 @@ stdenv.mkDerivation rec {
     updateScript = nix-update-script {
       attrPath = pname;
     };
+    tests = {
+      inherit ninja php spamassassin;
+    };
   };
 
   meta = with lib; {
