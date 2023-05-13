From: "figsoda" <figsoda@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tensorman: 0.1.0 -> unstable-2023-03-13
Date: Sat, 13 May 2023 01:16:07 +0000
Message-ID: <231567.patch.e8b5be784961@nixpkgs.nixlore.dev>
In-Reply-To: <231567@nixpkgs.nixlore.dev>
References: <231567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231567/commits/e8b5be784961265f75a824e3e09a764e2fa07bf7
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/pop-os/tensorman/compare/0.1.0...b1125f71b55a8d9a4d674a62fa1e8868d40d0f0d
---
 pkgs/tools/misc/tensorman/default.nix | 22 +++++++++++-----------
 pkgs/top-level/all-packages.nix       |  4 +---
 2 files changed, 12 insertions(+), 14 deletions(-)

diff --git a/pkgs/tools/misc/tensorman/default.nix b/pkgs/tools/misc/tensorman/default.nix
index 307a472c73f7..c5742b21afa4 100644
--- a/pkgs/tools/misc/tensorman/default.nix
+++ b/pkgs/tools/misc/tensorman/default.nix
@@ -1,25 +1,25 @@
-{ pkg-config, lib, rustPlatform, rustc, cargo, docker, openssl, fetchFromGitHub }:
+{ lib
+, rustPlatform
+, fetchFromGitHub
+}:
 
-rustPlatform.buildRustPackage rec {
+rustPlatform.buildRustPackage {
   pname = "tensorman";
-  version = "0.1.0";
+  version = "unstable-2023-03-13";
 
   src = fetchFromGitHub {
     owner = "pop-os";
     repo = "tensorman";
-    rev = version;
-    sha256 = "0ywb53snvymmwh10hm6whckz7dwmpqa4rxiggd24y178jdfrm2ns";
+    rev = "b1125f71b55a8d9a4d674a62fa1e8868d40d0f0d";
+    hash = "sha256-WMX+nzNQTGeSUxOfMHo+U0ICYx8rttXpQrQClwU2zX8=";
   };
 
-  nativeBuildInputs = [ pkg-config ];
-  buildInputs = [ openssl ];
-  cargoSha256 = "1lza3kc43581a09ss82bb5p0r74dy7si2x07cj4cb8dizl60b71v";
+  cargoHash = "sha256-y/AE2jTVetqBBExBlPEB0LwIVk+LjB2i0ZjijLPs9js=";
 
   meta = with lib; {
     description = "Utility for easy management of Tensorflow containers";
-    homepage = "https://github.com/pop-os/tensorman/";
-    license = lib.licenses.gpl3;
-    platforms =  [ "x86_64-linux" ];
+    homepage = "https://github.com/pop-os/tensorman";
+    license = licenses.gpl3Only;
     maintainers = with maintainers; [ thefenriswolf ];
   };
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 56043e998bfe..eed4f7d20a54 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -33819,9 +33819,7 @@ with pkgs;
 
   spike = callPackage ../applications/virtualization/spike { };
 
-  tensorman = callPackage ../tools/misc/tensorman {
-    openssl = openssl_1_1;
-  };
+  tensorman = callPackage ../tools/misc/tensorman { };
 
   spideroak = callPackage ../applications/networking/spideroak { };
 
