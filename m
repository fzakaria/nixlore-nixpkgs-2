From: "TilCreator J" <tilcreator@tc-j.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] pipecontrol: small fixes
Date: Sat, 19 Mar 2022 02:19:34 +0000
Message-ID: <164808.patch.aeb5341011f3@nixpkgs.nixlore.dev>
In-Reply-To: <164808@nixpkgs.nixlore.dev>
References: <164808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164808/commits/aeb5341011f3cb07a9f93ac03d447dce691bd9b7
X-GitHub-Login: TilCreator
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Fabian Affolter <mail@fabian-affolter.ch>
---
 pkgs/applications/audio/pipecontrol/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/audio/pipecontrol/default.nix b/pkgs/applications/audio/pipecontrol/default.nix
index ee36f14d361a..65404da3cee7 100644
--- a/pkgs/applications/audio/pipecontrol/default.nix
+++ b/pkgs/applications/audio/pipecontrol/default.nix
@@ -21,7 +21,7 @@ stdenv.mkDerivation rec {
   src = fetchFromGitHub {
     owner = "portaloffreedom";
     repo = pname;
-    rev = "v" + version;
+    rev = "v${version}";
     sha256 = "sha256-BeubRDx82MQX1gB7GnGJlQ2FyYX1S83C3gqPZgIjgoM=";
   };
 
@@ -30,6 +30,7 @@ stdenv.mkDerivation rec {
     extra-cmake-modules
     wrapQtAppsHook
   ];
+
   buildInputs = [
     pipewire
     qtbase
@@ -43,7 +44,7 @@ stdenv.mkDerivation rec {
   meta = with lib; {
     description = "Pipewire control GUI program in Qt (Kirigami2)";
     homepage = "https://github.com/portaloffreedom/pipecontrol";
-    license = licenses.gpl3;
+    license = licenses.gpl3Only;
     maintainers = with maintainers; [ tilcreator ];
   };
 }
