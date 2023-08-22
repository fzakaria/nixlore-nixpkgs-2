From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 069/100] libvirt: add patch for CVE-2023-2700
Date: Tue, 22 Aug 2023 07:33:18 +0000
Message-ID: <250698.patch.8912d8d91a1f@nixpkgs.nixlore.dev>
In-Reply-To: <250698@nixpkgs.nixlore.dev>
References: <250698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250698/commits/8912d8d91a1f4f41712da00ca08d00821f47492f
X-GitHub-Login: michaeladler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libvirt/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/libraries/libvirt/default.nix b/pkgs/development/libraries/libvirt/default.nix
index 5ed917b123a42..8582a446b0cf4 100644
--- a/pkgs/development/libraries/libvirt/default.nix
+++ b/pkgs/development/libraries/libvirt/default.nix
@@ -9,6 +9,7 @@
 , dnsmasq
 , docutils
 , fetchFromGitLab
+, fetchpatch
 , gettext
 , glib
 , gnutls
@@ -126,6 +127,11 @@ stdenv.mkDerivation rec {
 
   patches = [
     ./0001-meson-patch-in-an-install-prefix-for-building-on-nix.patch
+    (fetchpatch {
+      name = "CVE-2023-2700.patch";
+      url = "https://gitlab.com/libvirt/libvirt/-/commit/6425a311b8ad19d6f9c0b315bf1d722551ea3585.patch";
+      sha256 = "sha256-CXO7Xer+mR2ZxSy8aI6Nt1qNSGsjbXu3BxWE20k2TaI=";
+    })
   ] ++ lib.optionals enableZfs [
     (substituteAll {
       src = ./0002-substitute-zfs-and-zpool-commands.patch;
