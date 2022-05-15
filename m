From: =?utf-8?q?Maciej_Kr=C3=BCger?= <mkg20001@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] odoo: expose tests
Date: Sun, 15 May 2022 06:26:23 +0000
Message-ID: <173104.patch.87889d80309f@nixpkgs.nixlore.dev>
In-Reply-To: <173104@nixpkgs.nixlore.dev>
References: <173104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173104/commits/87889d80309f2a10ac15dfdbde3a4d4200b86960
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/finance/odoo/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/applications/finance/odoo/default.nix b/pkgs/applications/finance/odoo/default.nix
index 9e1c9955c08c..3ef105234827 100644
--- a/pkgs/applications/finance/odoo/default.nix
+++ b/pkgs/applications/finance/odoo/default.nix
@@ -4,6 +4,7 @@
 , python3
 , nodePackages
 , wkhtmltopdf
+, nixosTests
 }:
 
 let
@@ -141,6 +142,9 @@ in python.pkgs.buildPythonApplication rec {
 
   passthru = {
     updateScript = ./update.sh;
+    tests = {
+      inherit (nixosTests) odoo;
+    };
   };
 
   meta = with lib; {
