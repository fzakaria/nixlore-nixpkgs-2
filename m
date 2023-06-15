From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nix-ld: 1.2.1 -> 1.2.2
Date: Thu, 15 Jun 2023 18:40:01 +0000
Message-ID: <237962.patch.d0c86d336b24@nixpkgs.nixlore.dev>
In-Reply-To: <237962@nixpkgs.nixlore.dev>
References: <237962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237962/commits/d0c86d336b24fa5e430254651128de668ed08591
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/mic92/nix-ld/compare/1.2.1...1.2.2
---
 nixos/tests/nix-ld.nix                    | 3 ---
 pkgs/os-specific/linux/nix-ld/default.nix | 4 ++--
 2 files changed, 2 insertions(+), 5 deletions(-)

diff --git a/nixos/tests/nix-ld.nix b/nixos/tests/nix-ld.nix
index c62c0437e04e..8733f5b0c397 100644
--- a/nixos/tests/nix-ld.nix
+++ b/nixos/tests/nix-ld.nix
@@ -13,8 +13,5 @@ import ./make-test-python.nix ({ lib, pkgs, ...} :
   testScript = ''
     start_all()
     machine.succeed("hello")
-
-    # test fallback if NIX_LD is not set
-    machine.succeed("unset NIX_LD; unset NIX_LD_LIBRARY_PATH; hello")
  '';
 })
diff --git a/pkgs/os-specific/linux/nix-ld/default.nix b/pkgs/os-specific/linux/nix-ld/default.nix
index 534955f0b857..2b6ff268bbf4 100644
--- a/pkgs/os-specific/linux/nix-ld/default.nix
+++ b/pkgs/os-specific/linux/nix-ld/default.nix
@@ -12,13 +12,13 @@ let
 in
 stdenv.mkDerivation rec {
   pname = "nix-ld";
-  version = "1.2.1";
+  version = "1.2.2";
 
   src = fetchFromGitHub {
     owner = "mic92";
     repo = "nix-ld";
     rev = version;
-    sha256 = "sha256-NitUt9LBJMpAbbKC98aRPYMfxZFq3PHH6ieqM4MVO08=";
+    sha256 = "sha256-+z9t7BLugZO1WhyYEq6FI38TMh2EwfgfAv3RDFSjwtc=";
   };
 
   doCheck = true;
