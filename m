From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] etesync-dav: add passthru.tests
Date: Sat, 29 Apr 2023 19:51:58 +0000
Message-ID: <228978.patch.1bb2506ed94d@nixpkgs.nixlore.dev>
In-Reply-To: <228978@nixpkgs.nixlore.dev>
References: <228978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228978/commits/1bb2506ed94d12380b10702f9f37294eb3987e84
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/etesync-dav/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/applications/misc/etesync-dav/default.nix b/pkgs/applications/misc/etesync-dav/default.nix
index b1fb1fea467c..abf01ff83950 100644
--- a/pkgs/applications/misc/etesync-dav/default.nix
+++ b/pkgs/applications/misc/etesync-dav/default.nix
@@ -1,6 +1,7 @@
 { lib
 , stdenv
 , fetchpatch
+, nixosTests
 , python3
 , radicale3
 }:
@@ -71,6 +72,10 @@ in python.pkgs.buildPythonApplication rec {
 
   doCheck = false;
 
+  passthru.tests = {
+    inherit (nixosTests) etesync-dav;
+  };
+
   meta = with lib; {
     homepage = "https://www.etesync.com/";
     description = "Secure, end-to-end encrypted, and privacy respecting sync for contacts, calendars and tasks";
