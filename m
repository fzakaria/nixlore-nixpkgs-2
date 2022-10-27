From: "Samuel Ainsworth" <skainsworth@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mujoco: refactor `meta`
Date: Thu, 27 Oct 2022 21:37:21 +0000
Message-ID: <198145.patch.97c4e240a872@nixpkgs.nixlore.dev>
In-Reply-To: <198145@nixpkgs.nixlore.dev>
References: <198145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198145/commits/97c4e240a872e7506a60f2d358f7bf6bae898cd5
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Florian <florian.brandes@posteo.de>
---
 pkgs/applications/science/robotics/mujoco/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/science/robotics/mujoco/default.nix b/pkgs/applications/science/robotics/mujoco/default.nix
index d0182c489fa0..4af3d6899fa9 100644
--- a/pkgs/applications/science/robotics/mujoco/default.nix
+++ b/pkgs/applications/science/robotics/mujoco/default.nix
@@ -113,10 +113,10 @@ stdenv.mkDerivation rec {
     ln -s ${tinyxml2} build/_deps/tinyxml2-src
   '';
 
-  meta = {
+  meta = with lib; {
     description = "Multi-Joint dynamics with Contact. A general purpose physics simulator.";
     homepage = "https://mujoco.org/";
-    license = lib.licenses.asl20;
-    maintainers = [ lib.maintainers.samuela ];
+    license = licenses.asl20;
+    maintainers = with maintainers; [ samuela ];
   };
 }
