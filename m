From: "Julius de Bruijn" <julius+github@nauk.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] beets: fix pygobject issues
Date: Tue, 02 Aug 2022 18:37:58 +0000
Message-ID: <184871.patch.141ec34c9a8c@nixpkgs.nixlore.dev>
In-Reply-To: <184871@nixpkgs.nixlore.dev>
References: <184871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184871/commits/141ec34c9a8c3b6ec04324d18b624abec981c5f4
X-GitHub-Login: pimeys
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/audio/beets/common.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/tools/audio/beets/common.nix b/pkgs/tools/audio/beets/common.nix
index 9a81c7518e5e..f419ba00626e 100644
--- a/pkgs/tools/audio/beets/common.nix
+++ b/pkgs/tools/audio/beets/common.nix
@@ -63,6 +63,11 @@ python3Packages.buildPythonApplication rec {
     unidecode
   ] ++ (concatMap (p: p.propagatedBuildInputs) (attrValues enabledPlugins));
 
+  # see: https://github.com/NixOS/nixpkgs/issues/56943#issuecomment-1131643663
+  nativeBuildInputs = [
+    gobject-introspection
+  ];
+
   buildInputs = [
   ] ++ (with gst_all_1; [
     gst-plugins-base
