From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 015/100] pkgsMusl.colord: enable the daemon
Date: Sun, 28 Aug 2022 13:30:28 +0000
Message-ID: <188631.patch.36c03d0f55d3@nixpkgs.nixlore.dev>
In-Reply-To: <188631@nixpkgs.nixlore.dev>
References: <188631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188631/commits/36c03d0f55d3fcc0518f898fa5da9a0b5fba7090
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since f95d9a668ef ("pkgsMusl.polkit: fix build"), pkgsMusl.polkit
builds, which means the colord daemon can also build in pkgsMusl.
---
 pkgs/tools/misc/colord/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/misc/colord/default.nix b/pkgs/tools/misc/colord/default.nix
index 77d06a6848ac..c2a3cd10803f 100644
--- a/pkgs/tools/misc/colord/default.nix
+++ b/pkgs/tools/misc/colord/default.nix
@@ -26,7 +26,7 @@
 , docbook_xml_dtd_412
 , gtk-doc
 , libxslt
-, enableDaemon ? !stdenv.hostPlatform.isMusl || stdenv.hostPlatform.isStatic
+, enableDaemon ? true
 }:
 
 stdenv.mkDerivation rec {
