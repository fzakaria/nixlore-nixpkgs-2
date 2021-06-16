From: "Vincent Bernat" <vincent@bernat.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lldpd: add patch for CVE-2020-27827
Date: Wed, 16 Jun 2021 08:28:35 +0000
Message-ID: <127053.patch.7b69cd386533@nixpkgs.nixlore.dev>
In-Reply-To: <127053@nixpkgs.nixlore.dev>
References: <127053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127053/commits/7b69cd38653308bbf7d91044909035dd17b77f5e
X-GitHub-Login: vincentbernat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These are the two patches listed here:
 https://lldpd.github.io/security.html

Fix #120396

Signed-off-by: Vincent Bernat <vincent@bernat.ch>
---
 pkgs/tools/networking/lldpd/default.nix | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/pkgs/tools/networking/lldpd/default.nix b/pkgs/tools/networking/lldpd/default.nix
index 8462d907a1f6..b2d7e73d0613 100644
--- a/pkgs/tools/networking/lldpd/default.nix
+++ b/pkgs/tools/networking/lldpd/default.nix
@@ -1,5 +1,6 @@
 { stdenv, lib, fetchurl, pkgconfig, removeReferencesTo
 , libevent, readline, net-snmp, openssl
+, fetchpatch
 }:
 
 stdenv.mkDerivation rec {
@@ -11,6 +12,20 @@ stdenv.mkDerivation rec {
     sha256 = "16fbqrs3l976gdslx647nds8x7sz4h5h3h4l4yxzrayvyh9b5lrd";
   };
 
+  patches = [
+    (fetchpatch {
+      name = "CVE-2020-27827-1.patch";
+      url = "https://github.com/lldpd/lldpd/commit/a8d3c90feca548fc0656d95b5d278713db86ff61.patch";
+      sha256 = "135hnq3wzga3zpmpy65jyyqyn67id9di1y3kv2qczp5jdgxfx9cy";
+    })
+    (fetchpatch {
+      name = "CVE-2020-27827-2.patch";
+      url = "https://github.com/lldpd/lldpd/commit/7d60bf30effc4c88f17f3d58ecaa72479f16d4be.patch";
+      sha256 = "0b2j8sn2z7p9250iki7rx88f9cdrxv5by7cbmmmwa0h4c5cb6b61";
+      excludes = [ "NEWS" ];
+    })
+  ];
+
   configureFlags = [
     "--localstatedir=/var"
     "--enable-pie"
