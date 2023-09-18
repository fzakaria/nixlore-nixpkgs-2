From: "Emily Trau" <emily@downunderctf.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] minimal-bootstrap.musl: remove optional gawk dependency
Date: Mon, 18 Sep 2023 02:24:22 +0000
Message-ID: <255797.patch.1340efd49058@nixpkgs.nixlore.dev>
In-Reply-To: <255797@nixpkgs.nixlore.dev>
References: <255797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255797/commits/1340efd49058147ccf9bae2ae74b47923acb9f27
X-GitHub-Login: emilytrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

appears to only be used to optionally add extra debugging information
---
 pkgs/os-specific/linux/minimal-bootstrap/default.nix      | 2 --
 pkgs/os-specific/linux/minimal-bootstrap/musl/1.1.nix     | 2 --
 pkgs/os-specific/linux/minimal-bootstrap/musl/default.nix | 2 --
 3 files changed, 6 deletions(-)

diff --git a/pkgs/os-specific/linux/minimal-bootstrap/default.nix b/pkgs/os-specific/linux/minimal-bootstrap/default.nix
index d13e7ae63bab..44cf8bfdb7b8 100644
--- a/pkgs/os-specific/linux/minimal-bootstrap/default.nix
+++ b/pkgs/os-specific/linux/minimal-bootstrap/default.nix
@@ -148,12 +148,10 @@ lib.makeScope
       bash = bash_2_05;
       tinycc = tinycc-mes;
       gnused = gnused-mes;
-      gawk = gawk-mes;
     };
 
     musl = callPackage ./musl {
       gcc = gcc46;
-      gawk = gawk-mes;
     };
 
     stage0-posix = callPackage ./stage0-posix { };
diff --git a/pkgs/os-specific/linux/minimal-bootstrap/musl/1.1.nix b/pkgs/os-specific/linux/minimal-bootstrap/musl/1.1.nix
index ee551d7da65f..eceb9b72aeb6 100644
--- a/pkgs/os-specific/linux/minimal-bootstrap/musl/1.1.nix
+++ b/pkgs/os-specific/linux/minimal-bootstrap/musl/1.1.nix
@@ -8,7 +8,6 @@
 , gnupatch
 , gnused
 , gnugrep
-, gawk
 , gnutar
 , gzip
 }:
@@ -74,7 +73,6 @@ bash.runCommand "${pname}-${version}" {
     gnupatch
     gnused
     gnugrep
-    gawk
     gnutar
     gzip
   ];
diff --git a/pkgs/os-specific/linux/minimal-bootstrap/musl/default.nix b/pkgs/os-specific/linux/minimal-bootstrap/musl/default.nix
index 3bd69f4c3478..5ccfbdf67080 100644
--- a/pkgs/os-specific/linux/minimal-bootstrap/musl/default.nix
+++ b/pkgs/os-specific/linux/minimal-bootstrap/musl/default.nix
@@ -8,7 +8,6 @@
 , gnumake
 , gnugrep
 , gnused
-, gawk
 , gnutar
 , gzip
 }:
@@ -30,7 +29,6 @@ bash.runCommand "${pname}-${version}" {
     gnumake
     gnused
     gnugrep
-    gawk
     gnutar
     gzip
   ];
