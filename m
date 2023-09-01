From: "Marcus Ramberg" <marcus@means.no>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nimdow: 0.7.36->0.7.37
Date: Fri, 01 Sep 2023 11:01:46 +0000
Message-ID: <252752.patch.0ef597bbe905@nixpkgs.nixlore.dev>
In-Reply-To: <252752@nixpkgs.nixlore.dev>
References: <252752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252752/commits/0ef597bbe90508b21be8c4e06116d325d57ad6df
X-GitHub-Login: marcusramberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/window-managers/nimdow/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/window-managers/nimdow/default.nix b/pkgs/applications/window-managers/nimdow/default.nix
index 0887a9b33dc14..3d54d8f8de58e 100644
--- a/pkgs/applications/window-managers/nimdow/default.nix
+++ b/pkgs/applications/window-managers/nimdow/default.nix
@@ -1,18 +1,18 @@
 { lib, fetchFromGitHub, nimPackages, libX11, libXft, libXinerama }:
 nimPackages.buildNimPackage rec {
   pname = "nimdow";
-  version = "0.7.36";
 
+  version = "0.7.37";
 
   src = fetchFromGitHub {
     owner = "avahe-kellenberger";
     repo = pname;
     rev = "v${version}";
-    hash = "sha256-+36wxKgboOd3HvGnD555WySzJWGL39DaFXmIaFYtSN8=";
+    hash = "sha256-930wDS0UW65QzpUHHOuM25oi/OhFmG0Q7N05ftu7XlI=";
   };
 
 
-  buildInputs = with nimPackages; [ parsetoml x11 safeset libX11 libXft libXinerama ];
+  buildInputs = with nimPackages; [ parsetoml x11 safeseq safeset libX11 libXft libXinerama ];
 
   postInstall = ''
     install -D config.default.toml $out/share/nimdow/config.default.toml
