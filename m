From: "lucasew" <lucas59356@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ciscoPacketTracer8: 8.2.0 -> 8.2.1
Date: Sun, 02 Apr 2023 13:36:56 +0000
Message-ID: <224367.patch.efac813217d2@nixpkgs.nixlore.dev>
In-Reply-To: <224367@nixpkgs.nixlore.dev>
References: <224367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224367/commits/efac813217d29ac76002d9b0d594eae4abf9262d
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: lucasew <lucas59356@gmail.com>
---
 pkgs/applications/networking/cisco-packet-tracer/8.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/cisco-packet-tracer/8.nix b/pkgs/applications/networking/cisco-packet-tracer/8.nix
index 4d4f65c30661..6667410af2b2 100644
--- a/pkgs/applications/networking/cisco-packet-tracer/8.nix
+++ b/pkgs/applications/networking/cisco-packet-tracer/8.nix
@@ -23,10 +23,11 @@
 , nss
 , requireFile
 , xorg
+, wayland
 }:
 
 let
-  version = "8.2.0";
+  version = "8.2.1";
 
   ptFiles = stdenv.mkDerivation {
     name = "PacketTracer8Drv";
@@ -35,7 +36,7 @@ let
     dontUnpack = true;
     src = requireFile {
       name = "CiscoPacketTracer_${builtins.replaceStrings ["."] [""] version}_Ubuntu_64bit.deb";
-      sha256 = "1b19885d59f6130ee55414fb02e211a1773460689db38bfd1ac7f0d45117ed16";
+      sha256 = "428338ac32a474d4c9e930433c202cfa5d7b24b9eca50165972f41eb484e07ba";
       url = "https://www.netacad.com";
     };
 
@@ -57,6 +58,7 @@ let
       makeWrapper
       nspr
       nss
+      wayland
     ] ++ (with xorg; [
       libICE
       libSM
