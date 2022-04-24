From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vpnc: enable parallel building
Date: Sun, 24 Apr 2022 10:10:14 +0000
Message-ID: <170078.patch.983589949fb0@nixpkgs.nixlore.dev>
In-Reply-To: <170078@nixpkgs.nixlore.dev>
References: <170078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170078/commits/983589949fb0bb7ac15ec75ebb7fcfc7ee1d7d94
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Built successfully at -j48.
---
 pkgs/tools/networking/vpnc/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/tools/networking/vpnc/default.nix b/pkgs/tools/networking/vpnc/default.nix
index ed61c5ade911..4fbb26eba21d 100644
--- a/pkgs/tools/networking/vpnc/default.nix
+++ b/pkgs/tools/networking/vpnc/default.nix
@@ -31,6 +31,8 @@ stdenv.mkDerivation {
     patchShebangs src/makeman.pl
   '';
 
+  enableParallelBuilding = true;
+
   meta = with lib; {
     homepage = "https://davidepucci.it/doc/vpnc/";
     description = "Virtual private network (VPN) client for Cisco's VPN concentrators";
