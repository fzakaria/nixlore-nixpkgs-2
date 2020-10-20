From: "Ben Gamari" <ben@smart-cactus.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] freecad: Enable parallel building
Date: Tue, 20 Oct 2020 18:11:29 +0000
Message-ID: <101198.patch.f281565c1ac0@nixpkgs.nixlore.dev>
In-Reply-To: <101198@nixpkgs.nixlore.dev>
References: <101198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101198/commits/f281565c1ac0cf84eeff6159180dd8b49d07ead3
X-GitHub-Login: bgamari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/graphics/freecad/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/graphics/freecad/default.nix b/pkgs/applications/graphics/freecad/default.nix
index f9322add5c09..6a9a7346b7d5 100644
--- a/pkgs/applications/graphics/freecad/default.nix
+++ b/pkgs/applications/graphics/freecad/default.nix
@@ -66,6 +66,8 @@ in mkDerivation rec {
     mv $out/share/doc $out
   '';
 
+  enableParallelBuilding = true;
+
   meta = with stdenv.lib; {
     description = "General purpose Open Source 3D CAD/MCAD/CAx/CAE/PLM modeler";
     homepage = "https://www.freecadweb.org/";
