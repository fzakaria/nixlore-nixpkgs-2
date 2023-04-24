From: "Emily Trau" <me@angus.ws>
To: nixpkgs@nixlore.dev
Subject: [PATCH 32/35] minimal-bootstrap: remove redundant definition
Date: Mon, 24 Apr 2023 05:08:26 +0000
Message-ID: <227914.patch.365597483fa3@nixpkgs.nixlore.dev>
In-Reply-To: <227914@nixpkgs.nixlore.dev>
References: <227914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227914/commits/365597483fa31442cafa9c60cca177965904b677
X-GitHub-Login: emilytrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/minimal-bootstrap/default.nix            | 2 --
 .../linux/minimal-bootstrap/stage0-posix/default.nix            | 2 --
 2 files changed, 4 deletions(-)

diff --git a/pkgs/os-specific/linux/minimal-bootstrap/default.nix b/pkgs/os-specific/linux/minimal-bootstrap/default.nix
index 4436cfa3183b..fd1693e761b6 100644
--- a/pkgs/os-specific/linux/minimal-bootstrap/default.nix
+++ b/pkgs/os-specific/linux/minimal-bootstrap/default.nix
@@ -4,8 +4,6 @@
 }:
 
 lib.makeScope newScope (self: with self; {
-  callPackage = self.callPackage;
-
   fetchurl = import ../../../build-support/fetchurl/boot.nix {
     inherit (stdenv.buildPlatform) system;
   };
diff --git a/pkgs/os-specific/linux/minimal-bootstrap/stage0-posix/default.nix b/pkgs/os-specific/linux/minimal-bootstrap/stage0-posix/default.nix
index 12c106e0a8a4..716b00390784 100644
--- a/pkgs/os-specific/linux/minimal-bootstrap/stage0-posix/default.nix
+++ b/pkgs/os-specific/linux/minimal-bootstrap/stage0-posix/default.nix
@@ -3,8 +3,6 @@
 }:
 
 lib.makeScope newScope (self: with self; {
-  callPackage = self.callPackage;
-
   inherit (import ./bootstrap-sources.nix) version hex0-seed src;
 
   m2libc = src + "/M2libc";
