From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rnote: build cli
Date: Fri, 28 Apr 2023 20:43:21 +0000
Message-ID: <228790.patch.4a77f8cad904@nixpkgs.nixlore.dev>
In-Reply-To: <228790@nixpkgs.nixlore.dev>
References: <228790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228790/commits/4a77f8cad904e1df22ff45249fd88c1d8d3d907f
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/graphics/rnote/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/applications/graphics/rnote/default.nix b/pkgs/applications/graphics/rnote/default.nix
index 01d9c653d311..133a72460a85 100644
--- a/pkgs/applications/graphics/rnote/default.nix
+++ b/pkgs/applications/graphics/rnote/default.nix
@@ -59,6 +59,10 @@ stdenv.mkDerivation rec {
 
   dontUseCmakeConfigure = true;
 
+  mesonFlags = [
+    (lib.mesonBool "cli" true)
+  ];
+
   buildInputs = [
     glib
     gstreamer
