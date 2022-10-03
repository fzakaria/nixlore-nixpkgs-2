From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 42/58] dnsmasq: add patch for CVE-2022-0934
Date: Mon, 03 Oct 2022 20:12:48 +0000
Message-ID: <194284.patch.67c6c4368552@nixpkgs.nixlore.dev>
In-Reply-To: <194284@nixpkgs.nixlore.dev>
References: <194284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194284/commits/67c6c43685528c88a89471d0e92c23a56c60defd
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/dnsmasq/default.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/tools/networking/dnsmasq/default.nix b/pkgs/tools/networking/dnsmasq/default.nix
index ba17f10e96c7..29827d205ea5 100644
--- a/pkgs/tools/networking/dnsmasq/default.nix
+++ b/pkgs/tools/networking/dnsmasq/default.nix
@@ -24,6 +24,15 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-KNUs/J4gBKxPhSdPUrMuFke028l2G4Ln3h5BxJkH6wg=";
   };
 
+  patches = [
+    (fetchpatch {
+      name = "CVE-2022-0934.patch";
+      url = "https://thekelleys.org.uk/gitweb/?p=dnsmasq.git;a=patch;h=03345ecefeb0d82e3c3a4c28f27c3554f0611b39";
+      excludes = [ "CHANGELOG" ];
+      sha256 = "sha256-cordOsHQB3g3kEIUYaGastZ2fGKJsJSl+6+AErVdHr0=";
+    })
+  ];
+
   postPatch = lib.optionalString stdenv.hostPlatform.isLinux ''
     sed '1i#include <linux/sockios.h>' -i src/dhcp.c
   '';
