From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/16] python310Packages.napari-plugin-engine: add pythonImportsCheck
Date: Fri, 24 Feb 2023 20:33:32 +0000
Message-ID: <218077.patch.f6e9dc1ae3d7@nixpkgs.nixlore.dev>
In-Reply-To: <218077@nixpkgs.nixlore.dev>
References: <218077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218077/commits/f6e9dc1ae3d7dd392cde5220e4f95e1e636169c2
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/napari-plugin-engine/default.nix           | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/napari-plugin-engine/default.nix b/pkgs/development/python-modules/napari-plugin-engine/default.nix
index 10a86c8db03a..8b9a015e0065 100644
--- a/pkgs/development/python-modules/napari-plugin-engine/default.nix
+++ b/pkgs/development/python-modules/napari-plugin-engine/default.nix
@@ -29,6 +29,10 @@ buildPythonPackage rec {
   # Circular dependency: napari
   doCheck = false;
 
+  pythonImportsCheck = [
+    "napari_plugin_engine"
+  ];
+
   meta = with lib; {
     description = "First generation napari plugin engine";
     homepage = "https://github.com/napari/napari-plugin-engine";
