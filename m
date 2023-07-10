From: "Pierre Bourdon" <delroth@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ppp: build with libsystemd support
Date: Mon, 10 Jul 2023 22:39:57 +0000
Message-ID: <242726.patch.38da3ffb4c2a@nixpkgs.nixlore.dev>
In-Reply-To: <242726@nixpkgs.nixlore.dev>
References: <242726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242726/commits/38da3ffb4c2a4aa8e732c9207b6a0d40b1a29140
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/ppp/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/tools/networking/ppp/default.nix b/pkgs/tools/networking/ppp/default.nix
index 535545f42bc2..807a1771f07c 100644
--- a/pkgs/tools/networking/ppp/default.nix
+++ b/pkgs/tools/networking/ppp/default.nix
@@ -7,6 +7,7 @@
 , autoreconfHook
 , openssl
 , bash
+, systemd
 , nixosTests
 , writeTextDir
 }:
@@ -26,6 +27,7 @@ stdenv.mkDerivation rec {
     "--localstatedir=/var"
     "--sysconfdir=/etc"
     "--with-openssl=${openssl.dev}"
+    "--enable-systemd"
   ];
 
   nativeBuildInputs = [
@@ -38,6 +40,7 @@ stdenv.mkDerivation rec {
     libxcrypt
     openssl
     bash
+    systemd
   ];
 
   postPatch = ''
