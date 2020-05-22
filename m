From: "Antoine Richard" <Avzgui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Update default.nix
Date: Fri, 22 May 2020 15:27:34 +0000
Message-ID: <88612.patch.66041f061c9c@nixpkgs.nixlore.dev>
In-Reply-To: <88612@nixpkgs.nixlore.dev>
References: <88612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88612/commits/66041f061c9c28634d1fe6b8be425c133f2781db
X-GitHub-Login: a-t-richard
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/secp256k1/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/secp256k1/default.nix b/pkgs/development/python-modules/secp256k1/default.nix
index 2e22c0bbc775..98f464725dae 100644
--- a/pkgs/development/python-modules/secp256k1/default.nix
+++ b/pkgs/development/python-modules/secp256k1/default.nix
@@ -36,7 +36,7 @@ buildPythonPackage rec {
   '';
 
   postPatch = ''
-    substituteInPlace setup.py --replace "[int(i) for i in setuptools_version.split('.')] < [3, 3]" "setuptools_version < '3.3'"
+    substituteInPlace setup.py --replace "int(i)" "int(i) if i.isdigit() else 0"
     substituteInPlace setup.py --replace ", 'pytest-runner==2.6.2'" ""
   '';
 
