From: "Antoine Richard" <Avzgui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Update default.nix
Date: Fri, 22 May 2020 15:27:35 +0000
Message-ID: <88612.patch.cef0d5da1223@nixpkgs.nixlore.dev>
In-Reply-To: <88612@nixpkgs.nixlore.dev>
References: <88612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88612/commits/cef0d5da1223fda642379b06476774cb9b181d4a
X-GitHub-Login: a-t-richard
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/secp256k1/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/secp256k1/default.nix b/pkgs/development/python-modules/secp256k1/default.nix
index 98f464725dae..3cd6b2fe3ccd 100644
--- a/pkgs/development/python-modules/secp256k1/default.nix
+++ b/pkgs/development/python-modules/secp256k1/default.nix
@@ -36,7 +36,7 @@ buildPythonPackage rec {
   '';
 
   postPatch = ''
-    substituteInPlace setup.py --replace "int(i)" "int(i) if i.isdigit() else 0"
+    sed -i '38,45d' setup.py
     substituteInPlace setup.py --replace ", 'pytest-runner==2.6.2'" ""
   '';
 
