From: "Antoine Richard" <Avzgui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] fix secp256k1 broken package
Date: Fri, 22 May 2020 15:27:33 +0000
Message-ID: <88612.patch.6b93f7804c26@nixpkgs.nixlore.dev>
In-Reply-To: <88612@nixpkgs.nixlore.dev>
References: <88612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88612/commits/6b93f7804c26e4456061b23d432a2014ef6d9675
X-GitHub-Login: a-t-richard
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/secp256k1/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/secp256k1/default.nix b/pkgs/development/python-modules/secp256k1/default.nix
index 2cd7590b83d1..2e22c0bbc775 100644
--- a/pkgs/development/python-modules/secp256k1/default.nix
+++ b/pkgs/development/python-modules/secp256k1/default.nix
@@ -36,6 +36,7 @@ buildPythonPackage rec {
   '';
 
   postPatch = ''
+    substituteInPlace setup.py --replace "[int(i) for i in setuptools_version.split('.')] < [3, 3]" "setuptools_version < '3.3'"
     substituteInPlace setup.py --replace ", 'pytest-runner==2.6.2'" ""
   '';
 
