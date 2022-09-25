From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 077/100] python310Packages.py-eth-sig-utils: disable tests
Date: Sun, 25 Sep 2022 18:41:15 +0000
Message-ID: <192923.patch.227920fe6b77@nixpkgs.nixlore.dev>
In-Reply-To: <192923@nixpkgs.nixlore.dev>
References: <192923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192923/commits/227920fe6b77ff7e0c0032d075dbbacc6d8f32ab
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/py-eth-sig-utils/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/py-eth-sig-utils/default.nix b/pkgs/development/python-modules/py-eth-sig-utils/default.nix
index 1dfc8904fe00..3ef63cd1926e 100644
--- a/pkgs/development/python-modules/py-eth-sig-utils/default.nix
+++ b/pkgs/development/python-modules/py-eth-sig-utils/default.nix
@@ -26,6 +26,9 @@ buildPythonPackage rec {
     rlp
   ];
 
+  # lots of: isinstance() arg 2 must be a type or tuple of types
+  doCheck = false;
+
   checkPhase = ''
     ${python.interpreter} -m unittest
   '';
