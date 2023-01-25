From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@sap.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] beamPackages: remove interpreter option from package set
Date: Wed, 25 Jan 2023 13:55:00 +0000
Message-ID: <212613.patch.39b7b1057fb4@nixpkgs.nixlore.dev>
In-Reply-To: <212613@nixpkgs.nixlore.dev>
References: <212613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212613/commits/39b7b1057fb44cd15d847ba5caed2d384e21036c
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/beam-packages.nix | 8 --------
 1 file changed, 8 deletions(-)

diff --git a/pkgs/top-level/beam-packages.nix b/pkgs/top-level/beam-packages.nix
index c727db80db6a..fad6f3438c81 100644
--- a/pkgs/top-level/beam-packages.nix
+++ b/pkgs/top-level/beam-packages.nix
@@ -5,9 +5,6 @@
 , wxGTK32
 , buildPackages
 , stdenv
-, wxSupport ? true
-, systemd
-, systemdSupport ? lib.meta.availableOn stdenv.hostPlatform systemd
 }:
 
 let
@@ -34,7 +31,6 @@ in
       wxGTK = wxGTK32;
       parallelBuild = true;
       autoconf = buildPackages.autoconf269;
-      inherit wxSupport systemdSupport;
     };
     erlangR25_odbc = self.interpreters.erlangR25.override { odbcSupport = true; };
     erlangR25_javac = self.interpreters.erlangR25.override { javacSupport = true; };
@@ -49,7 +45,6 @@ in
       # Can be enabled since the bug has been fixed in https://github.com/erlang/otp/pull/2508
       parallelBuild = true;
       autoconf = buildPackages.autoconf269;
-      inherit wxSupport systemdSupport;
     };
     erlangR24_odbc = self.interpreters.erlangR24.override { odbcSupport = true; };
     erlangR24_javac = self.interpreters.erlangR24.override { javacSupport = true; };
@@ -65,7 +60,6 @@ in
       # Can be enabled since the bug has been fixed in https://github.com/erlang/otp/pull/2508
       parallelBuild = true;
       autoconf = buildPackages.autoconf269;
-      inherit wxSupport systemdSupport;
     };
     erlangR23_odbc = self.interpreters.erlangR23.override { odbcSupport = true; };
     erlangR23_javac = self.interpreters.erlangR23.override { javacSupport = true; };
@@ -81,7 +75,6 @@ in
       # Can be enabled since the bug has been fixed in https://github.com/erlang/otp/pull/2508
       parallelBuild = true;
       autoconf = buildPackages.autoconf269;
-      inherit wxSupport systemdSupport;
     };
     erlangR22_odbc = self.interpreters.erlangR22.override { odbcSupport = true; };
     erlangR22_javac = self.interpreters.erlangR22.override { javacSupport = true; };
@@ -95,7 +88,6 @@ in
       openssl = openssl_1_1;
       wxGTK = wxGTK32;
       autoconf = buildPackages.autoconf269;
-      inherit wxSupport systemdSupport;
     };
     erlangR21_odbc = self.interpreters.erlangR21.override { odbcSupport = true; };
     erlangR21_javac = self.interpreters.erlangR21.override { javacSupport = true; };
