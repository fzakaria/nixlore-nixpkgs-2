From: "Ingo Blechschmidt" <iblech@web.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] libpcap: don't remove static library
Date: Sun, 21 Jun 2020 11:23:16 +0000
Message-ID: <91221.patch.6767a2c03451@nixpkgs.nixlore.dev>
In-Reply-To: <91221@nixpkgs.nixlore.dev>
References: <91221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91221/commits/6767a2c0345107689aa69aaeb62ea9f5a2d33660
X-GitHub-Login: iblech
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libpcap/default.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/development/libraries/libpcap/default.nix b/pkgs/development/libraries/libpcap/default.nix
index d9cb91e4fb3b..882ec992580d 100644
--- a/pkgs/development/libraries/libpcap/default.nix
+++ b/pkgs/development/libraries/libpcap/default.nix
@@ -28,10 +28,6 @@ stdenv.mkDerivation rec {
     substituteInPlace configure --replace " -arch i386" ""
   '';
 
-  postInstall = ''
-    rm -f $out/lib/libpcap.a
-  '';
-
   meta = {
     homepage = "https://www.tcpdump.org";
     description = "Packet Capture Library";
