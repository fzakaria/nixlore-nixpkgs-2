From: "nicoo" <nicoo@mur.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] mat2: Patch shebangs & run upstream's testsuite [WiP]
Date: Mon, 08 Feb 2021 17:10:59 +0000
Message-ID: <112413.patch.98496a3cc888@nixpkgs.nixlore.dev>
In-Reply-To: <112413@nixpkgs.nixlore.dev>
References: <112413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112413/commits/98496a3cc888f0a8f9d89e092d0bb0887c238f51
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are some failures left, involving docx/odt documents and archives.
---
 pkgs/tools/misc/mat2/default.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/misc/mat2/default.nix b/pkgs/tools/misc/mat2/default.nix
index 6b94af21fdef..0b1f91a67544 100644
--- a/pkgs/tools/misc/mat2/default.nix
+++ b/pkgs/tools/misc/mat2/default.nix
@@ -26,8 +26,12 @@ python3Packages.buildPythonPackage rec {
       gdk_pixbuf
     ]);
 
-  # Test runner seems to have incorrect PATH
-  doCheck = false;
+  # Ensures mat2 is executed with the right interpreter.
+  patchPhase = "patchShebangs ./mat2";
+
+  # TODO: Figure out why the testsuite fails with bwrap present
+  checkInputs = with pkgs; [ exiftool ffmpeg ];
+  preCheck = "python3 ./mat2 --check-dependencies";
 
   meta = with lib; {
     homepage = "https://0xacab.org/jvoisin/${pname}";
