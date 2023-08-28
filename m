From: "lucasew" <lucas59356@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 9/9] python3Packages.flet: patch it to use our flutter client
Date: Mon, 28 Aug 2023 02:08:25 +0000
Message-ID: <251877.patch.6f9175ebfacf@nixpkgs.nixlore.dev>
In-Reply-To: <251877@nixpkgs.nixlore.dev>
References: <251877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251877/commits/6f9175ebfacf6e9116b9f6f9a2337e07cf2d5dcb
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: lucasew <lucas59356@gmail.com>
---
 pkgs/development/python-modules/flet/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/python-modules/flet/default.nix b/pkgs/development/python-modules/flet/default.nix
index bb89e1b9f72be..c68c82849af72 100644
--- a/pkgs/development/python-modules/flet/default.nix
+++ b/pkgs/development/python-modules/flet/default.nix
@@ -29,6 +29,12 @@ buildPythonPackage rec {
     substituteInPlace pyproject.toml \
       --replace 'httpx = "^0.23' 'httpx = ">=0.23' \
       --replace 'watchdog = "^2' 'watchdog = ">=2'
+
+    substituteInPlace src/flet/flet.py \
+      --replace 'if not temp_flet_dir.exists()' 'if False' \
+      --replace 'str(app_path)' '"${flet-client-flutter}/bin/flet"'
+
+    cat src/flet/flet.py
   '';
 
   postFixup = ''
