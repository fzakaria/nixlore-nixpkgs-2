From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pcb2gcode: enableParallelBuilding = true
Date: Mon, 09 May 2022 11:31:25 +0000
Message-ID: <172171.patch.96766cc15e24@nixpkgs.nixlore.dev>
In-Reply-To: <172171@nixpkgs.nixlore.dev>
References: <172171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172171/commits/96766cc15e243f38b6fa1a656550cfeccedc5172
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/pcb2gcode/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/tools/misc/pcb2gcode/default.nix b/pkgs/tools/misc/pcb2gcode/default.nix
index 48fc7bc32b41..5bdf75095ffc 100644
--- a/pkgs/tools/misc/pcb2gcode/default.nix
+++ b/pkgs/tools/misc/pcb2gcode/default.nix
@@ -26,6 +26,8 @@ stdenv.mkDerivation rec {
 
   buildInputs = [ boost glibmm gtkmm2 gerbv librsvg ];
 
+  enableParallelBuilding = true;
+
   postPatch = ''
     substituteInPlace ./Makefile.am \
     --replace '`git describe --dirty --always --tags`' '${version}'
