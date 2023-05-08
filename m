From: "Alexis Hildebrandt" <afh@surryhill.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] yubioath-flutter: Relax python deps in helper
Date: Mon, 08 May 2023 12:40:59 +0000
Message-ID: <230674.patch.91f441cf77e4@nixpkgs.nixlore.dev>
In-Reply-To: <230674@nixpkgs.nixlore.dev>
References: <230674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230674/commits/91f441cf77e4495bf26bb35c12ac91f350473bbc
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/yubioath-flutter/helper.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/applications/misc/yubioath-flutter/helper.nix b/pkgs/applications/misc/yubioath-flutter/helper.nix
index e40f6a78c862..77dd379b6dc8 100644
--- a/pkgs/applications/misc/yubioath-flutter/helper.nix
+++ b/pkgs/applications/misc/yubioath-flutter/helper.nix
@@ -1,4 +1,5 @@
 { buildPythonApplication
+, python3
 , poetry-core
 , yubikey-manager
 , fido2
@@ -19,6 +20,12 @@ buildPythonApplication {
   sourceRoot = "${src.name}/helper";
   format = "pyproject";
 
+  nativeBuildInputs = [
+    python3.pkgs.pythonRelaxDepsHook
+  ];
+
+  pythonRelaxDeps = [ "yubikey-manager" ];
+
   postPatch = ''
     sed -i \
       -e 's,zxing-cpp = .*,zxing-cpp = "*",g' \
