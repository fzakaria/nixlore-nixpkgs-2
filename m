From: "Varun Madiath" <git@madiathv.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] unison: 2.53.2 -> 2.53.3
Date: Wed, 26 Jul 2023 16:07:01 +0000
Message-ID: <245554.patch.9d215505932c@nixpkgs.nixlore.dev>
In-Reply-To: <245554@nixpkgs.nixlore.dev>
References: <245554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245554/commits/9d215505932cf4eb43020e0290fa9aed9cb11779
X-GitHub-Login: vamega
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/sync/unison/default.nix         | 18 ++++++++++++++++--
 1 file changed, 16 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/sync/unison/default.nix b/pkgs/applications/networking/sync/unison/default.nix
index bd8a98a21a4a..ec1e2cd49990 100644
--- a/pkgs/applications/networking/sync/unison/default.nix
+++ b/pkgs/applications/networking/sync/unison/default.nix
@@ -16,13 +16,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "unison";
-  version = "2.53.2";
+  version = "2.53.3";
 
   src = fetchFromGitHub {
     owner = "bcpierce00";
     repo = "unison";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-H+70NZZP0cUsxetFcsjWEx2kENsgMdo/41wBwwaX6zg=";
+    sha256 = "sha256-XKQKNc0YpYrtXGmbDBMkIqelegrcgGhQQYBb78PsMBY=";
   };
 
   strictDeps = true;
@@ -48,6 +48,20 @@ stdenv.mkDerivation (finalAttrs: {
     mkdir -p $out/bin
   '';
 
+  installPhase = ''
+    install -D src/unison $out/bin/unison
+
+    if [ -f "src/unison-gui" ]; then
+       install -D src/unison-gui $out/bin/unison-gui
+    fi
+
+    if [ -f "src/unison-fsmonitor" ]; then
+       install -D src/unison-fsmonitor $out/bin/unison-fsmonitor
+    else
+      install -D src/fsmonitor.py $out/bin/fsmonitor.py
+    fi
+  '';
+
   postInstall = lib.optionalString enableX11 ''
     install -D $src/icons/U.svg $out/share/icons/hicolor/scalable/apps/unison.svg
   '';
