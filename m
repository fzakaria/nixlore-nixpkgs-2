From: "Bernardo Meurer" <bernardo@meurer.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] fwupd-efi: use GitHub sources
Date: Wed, 16 Nov 2022 03:50:13 +0000
Message-ID: <201441.patch.6accc8b7bf4e@nixpkgs.nixlore.dev>
In-Reply-To: <201441@nixpkgs.nixlore.dev>
References: <201441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201441/commits/6accc8b7bf4e842b801dc61586dd953e04ce4e06
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/firmware/fwupd-efi/default.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/os-specific/linux/firmware/fwupd-efi/default.nix b/pkgs/os-specific/linux/firmware/fwupd-efi/default.nix
index 56001cb225aa..4e6175d44219 100644
--- a/pkgs/os-specific/linux/firmware/fwupd-efi/default.nix
+++ b/pkgs/os-specific/linux/firmware/fwupd-efi/default.nix
@@ -1,6 +1,5 @@
 { lib
 , stdenv
-, fetchurl
 , fetchFromGitHub
 , substituteAll
 , pkg-config
@@ -14,9 +13,11 @@ stdenv.mkDerivation rec {
   pname = "fwupd-efi";
   version = "1.3";
 
-  src = fetchurl {
-    url = "https://people.freedesktop.org/~hughsient/releases/${pname}-${version}.tar.xz";
-    sha256 = "sha256-1Ys04TwhWYZ8ORJgr04kGO6/lI1I36sC6kcrVoP/r1k=";
+  src = fetchFromGitHub {
+    owner = "fwupd";
+    repo = pname;
+    rev = version;
+    hash = "sha256-GF2a4RW5H4ybaBe1CS1dQK7eradJ0pzNe77T5fQzhLc=";
   };
 
   nativeBuildInputs = [
