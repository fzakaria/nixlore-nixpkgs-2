From: "Theodore Ni" <3806110+tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 005/100] gphotos-sync: add build dependencies and fix constraints
Date: Tue, 01 Aug 2023 09:32:58 +0000
Message-ID: <246529.patch.b4c901232c13@nixpkgs.nixlore.dev>
In-Reply-To: <246529@nixpkgs.nixlore.dev>
References: <246529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246529/commits/b4c901232c130c2f05a23efb37c9b98dde45cd7d
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/backup/gphotos-sync/default.nix | 13 ++++++++++++-
 1 file changed, 12 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/backup/gphotos-sync/default.nix b/pkgs/tools/backup/gphotos-sync/default.nix
index 5315ee572353..d8c1467f65d3 100644
--- a/pkgs/tools/backup/gphotos-sync/default.nix
+++ b/pkgs/tools/backup/gphotos-sync/default.nix
@@ -21,7 +21,18 @@ python3.pkgs.buildPythonApplication rec {
     ./skip-network-tests.patch
   ];
 
-  nativeBuildInputs = [ python3.pkgs.pythonRelaxDepsHook ];
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace 'setuptools<' 'setuptools>=' \
+      --replace 'wheel==' 'wheel>='
+  '';
+
+  nativeBuildInputs = with python3.pkgs; [ 
+    pythonRelaxDepsHook
+    setuptools
+    wheel
+  ];
+
   pythonRelaxDeps = [
     "psutil"
     "exif"
