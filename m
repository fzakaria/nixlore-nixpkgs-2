From: "vldn-dev" <mail@vldn.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] i3ipc-autotiling: init at d521cd6
Date: Sun, 21 Jun 2020 17:31:21 +0000
Message-ID: <91244.patch.e193357e8b98@nixpkgs.nixlore.dev>
In-Reply-To: <91244@nixpkgs.nixlore.dev>
References: <91244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91244/commits/e193357e8b9882aab755af3e484b8655386c7c41
X-GitHub-Login: nullscm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Useful autotiling script for i3 & sway.
---
 .../window-managers/i3/i3ipc-autotiling.nix   | 28 +++++++++++++++++++
 1 file changed, 28 insertions(+)
 create mode 100755 pkgs/applications/window-managers/i3/i3ipc-autotiling.nix

diff --git a/pkgs/applications/window-managers/i3/i3ipc-autotiling.nix b/pkgs/applications/window-managers/i3/i3ipc-autotiling.nix
new file mode 100755
index 000000000000..34b9fa7b03f0
--- /dev/null
+++ b/pkgs/applications/window-managers/i3/i3ipc-autotiling.nix
@@ -0,0 +1,28 @@
+{ lib, python3Packages }:
+
+python3Packages.buildPythonApplication rec {
+  pname = "i3ipc-autotiling";
+  version = "d521cd6d26d0b3aadbd283fe4165235b5df386f2";
+  src = fetchTarball {
+    name = pname;
+    url = "https://github.com/nwg-piotr/autotiling/archive/${version}.tar.gz";
+     # Hash obtained using `nix-prefetch-url --unpack <url>`
+     sha256 = "1lz1fasm4586vw9y0hdl2fn56swb7jbsgi71n1jwdfl3bnhawv0s";
+   };
+   propagatedBuildInputs = [ python3Packages.i3ipc ];
+
+   dontBuild = true;
+   doCheck = false;
+   installPhase = ''
+    mkdir -p "$out/bin"
+    cp autotiling.py "$out/bin/autotiling"'';
+   postInstall = ''
+    makeWrapper ${python3Packages.python.interpreter} $out/bin/${pname}-python-interpreter
+    '';
+   meta = with lib; {
+     homepage = https://github.com/nwg-piotr/autotiling;
+     description = "Script for sway and i3 to automatically switch the horizontal / vertical window split orientation";
+     license = licenses.gpl3;
+     maintainers = with maintainers; [ nwg-piotr ];
+   };
+ }
