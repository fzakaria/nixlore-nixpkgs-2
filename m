From: =?utf-8?q?Jan_van_Br=C3=BCgge?= <supermanitu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] eprover: Add option to enable LFHOL reasoning
Date: Sun, 02 Jan 2022 10:42:09 +0000
Message-ID: <153190.patch.f79b811f2dd6@nixpkgs.nixlore.dev>
In-Reply-To: <153190@nixpkgs.nixlore.dev>
References: <153190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153190/commits/f79b811f2dd62f5ae46fc460164ebbd865cf9c44
X-GitHub-Login: jvanbruegge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using eprover as automated theorem prover for sledgehammer requires this
option.
---
 pkgs/applications/science/logic/eprover/default.nix | 4 +++-
 pkgs/top-level/all-packages.nix                     | 2 ++
 2 files changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/science/logic/eprover/default.nix b/pkgs/applications/science/logic/eprover/default.nix
index 3b757d40a694..400d636346c5 100644
--- a/pkgs/applications/science/logic/eprover/default.nix
+++ b/pkgs/applications/science/logic/eprover/default.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, fetchurl, which }:
+{ lib, stdenv, fetchurl, which, enableHO ? false }:
 
 stdenv.mkDerivation rec {
   pname = "eprover";
@@ -17,6 +17,8 @@ stdenv.mkDerivation rec {
   configureFlags = [
     "--exec-prefix=$(out)"
     "--man-prefix=$(out)/share/man"
+  ] ++ lib.optionals enableHO [
+    "--enable-ho"
   ];
 
   meta = with lib; {
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b55a618f44d6..d798645eb60d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -31965,6 +31965,8 @@ with pkgs;
 
   eprover = callPackage ../applications/science/logic/eprover { };
 
+  eprover-ho = callPackage ../applications/science/logic/eprover { enableHO = true; };
+
   gappa = callPackage ../applications/science/logic/gappa { };
 
   gfan = callPackage ../applications/science/math/gfan {};
