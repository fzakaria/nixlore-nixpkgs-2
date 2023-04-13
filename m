From: "Noah Santschi-Cooney" <noah@santschi-cooney.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libnvme: 1.2 -> 1.4
Date: Thu, 13 Apr 2023 20:10:12 +0000
Message-ID: <226071.patch.b60d084c7b5c@nixpkgs.nixlore.dev>
In-Reply-To: <226071@nixpkgs.nixlore.dev>
References: <226071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226071/commits/b60d084c7b5cfe0c6b592a62f6b4d650f43f62c0
X-GitHub-Login: Strum355
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/libnvme/default.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/libnvme/default.nix b/pkgs/os-specific/linux/libnvme/default.nix
index 6e7244ad8b99..17fad5410024 100644
--- a/pkgs/os-specific/linux/libnvme/default.nix
+++ b/pkgs/os-specific/linux/libnvme/default.nix
@@ -1,5 +1,6 @@
 { fetchFromGitHub
 , json_c
+, keyutils
 , lib
 , meson
 , ninja
@@ -8,12 +9,13 @@
 , pkg-config
 , python3
 , stdenv
+, swig
 , systemd
 }:
 
 stdenv.mkDerivation rec {
   pname = "libnvme";
-  version = "1.2";
+  version = "1.4";
 
   outputs = [ "out" "man" ];
 
@@ -21,7 +23,7 @@ stdenv.mkDerivation rec {
     owner = "linux-nvme";
     repo = "libnvme";
     rev = "v${version}";
-    sha256 = "sha256-U9Fj3OcBe32C0PKhI05eF/6jikHAvdyvXH16IY0rWxI=";
+    sha256 = "sha256-8DlEQ4LH6UhIHr0znJGqkuCosLHqA6hkJjmiCawNE1k=";
   };
 
   postPatch = ''
@@ -36,9 +38,11 @@ stdenv.mkDerivation rec {
     perl # for kernel-doc
     pkg-config
     python3
+    swig
   ];
 
   buildInputs = [
+    keyutils
     json_c
     openssl
     systemd
