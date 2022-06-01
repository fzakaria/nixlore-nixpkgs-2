From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@sap.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] manim: remove pytest-cov
Date: Wed, 01 Jun 2022 15:38:56 +0000
Message-ID: <175763.patch.fd4a00dfa8e7@nixpkgs.nixlore.dev>
In-Reply-To: <175763@nixpkgs.nixlore.dev>
References: <175763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175763/commits/fd4a00dfa8e7707eb5e6cd54ccfe2fee96e6830c
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/manim/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/video/manim/default.nix b/pkgs/applications/video/manim/default.nix
index edc084ef6a0f..bdaa216ffaa9 100644
--- a/pkgs/applications/video/manim/default.nix
+++ b/pkgs/applications/video/manim/default.nix
@@ -61,8 +61,9 @@ in python3.pkgs.buildPythonApplication rec {
 
   postPatch = ''
     substituteInPlace pyproject.toml \
-    --replace 'cloup = "^0.13.0"' 'cloup = "*"' \
-    --replace 'mapbox-earcut = "^0.12.10"' 'mapbox-earcut = "*"' \
+      --replace "--no-cov-on-fail --cov=manim --cov-report xml --cov-report term" "" \
+      --replace 'cloup = "^0.13.0"' 'cloup = "*"' \
+      --replace 'mapbox-earcut = "^0.12.10"' 'mapbox-earcut = "*"' \
   '';
 
   buildInputs = [ cairo ];
@@ -106,7 +107,6 @@ in python3.pkgs.buildPythonApplication rec {
 
 
   checkInputs = [
-    python3.pkgs.pytest-cov
     python3.pkgs.pytest-xdist
     python3.pkgs.pytestCheckHook
 
