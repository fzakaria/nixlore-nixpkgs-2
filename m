From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/10] pkgs/test: remove unused bindings
Date: Thu, 09 Dec 2021 17:46:59 +0000
Message-ID: <149892.patch.49626d1a3991@nixpkgs.nixlore.dev>
In-Reply-To: <149892@nixpkgs.nixlore.dev>
References: <149892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149892/commits/49626d1a3991814b02c077a8e42d5e0815189399
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/test/cross/default.nix | 2 +-
 pkgs/test/kernel.nix        | 5 -----
 2 files changed, 1 insertion(+), 6 deletions(-)

diff --git a/pkgs/test/cross/default.nix b/pkgs/test/cross/default.nix
index c5a241437732..cefc38097e1b 100644
--- a/pkgs/test/cross/default.nix
+++ b/pkgs/test/cross/default.nix
@@ -2,7 +2,7 @@
 
 let
 
-  testedSystems = lib.filterAttrs (name: value: let
+  testedSystems = lib.filterAttrs (_name: value: let
     platform = lib.systems.elaborate value;
   in platform.isLinux || platform.isWindows
   ) lib.systems.examples;
diff --git a/pkgs/test/kernel.nix b/pkgs/test/kernel.nix
index a4da10030332..ad66d1ef6b40 100644
--- a/pkgs/test/kernel.nix
+++ b/pkgs/test/kernel.nix
@@ -33,11 +33,6 @@ let
     { "NIXOS_TEST_BOOLEAN"  = no; }
   ];
 
-  optionalNoWins = mkMerge [
-    { NIXOS_FAKE_USB_DEBUG = option yes;}
-    { NIXOS_FAKE_USB_DEBUG = yes;}
-  ];
-
   allOptionalRemainOptional = mkMerge [
     { NIXOS_FAKE_USB_DEBUG = option yes;}
     { NIXOS_FAKE_USB_DEBUG = option yes;}
