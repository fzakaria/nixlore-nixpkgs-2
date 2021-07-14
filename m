From: "Mike Purvis" <mpurvis@clearpath.ai>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] orocos-kdl: 1.5.0 propagation fix
Date: Wed, 14 Jul 2021 01:20:54 +0000
Message-ID: <130147.patch.b312fdc62668@nixpkgs.nixlore.dev>
In-Reply-To: <130147@nixpkgs.nixlore.dev>
References: <130147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130147/commits/b312fdc6266801f8bc5d1d6504794a15ccfbf54c
X-GitHub-Login: mikepurvis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/orocos-kdl/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/orocos-kdl/default.nix b/pkgs/development/libraries/orocos-kdl/default.nix
index 032b67e683dc..4eb18c347c09 100644
--- a/pkgs/development/libraries/orocos-kdl/default.nix
+++ b/pkgs/development/libraries/orocos-kdl/default.nix
@@ -16,7 +16,7 @@ stdenv.mkDerivation rec {
   sourceRoot = "source/orocos_kdl";
 
   nativeBuildInputs = [ cmake ];
-  buildInputs = [ eigen ];
+  propagatedBuildInputs = [ eigen ];
 
   meta = with lib; {
     description = "Kinematics and Dynamics Library";
