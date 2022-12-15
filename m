From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python310Packages.pyxattr: update meta
Date: Thu, 15 Dec 2022 12:48:02 +0000
Message-ID: <206239.patch.41682f12c344@nixpkgs.nixlore.dev>
In-Reply-To: <206239@nixpkgs.nixlore.dev>
References: <206239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206239/commits/41682f12c344fb7362210e969d76564e4f8bbff0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyxattr/default.nix | 13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/pyxattr/default.nix b/pkgs/development/python-modules/pyxattr/default.nix
index 1ad0391ea34d..3fc032a16e94 100644
--- a/pkgs/development/python-modules/pyxattr/default.nix
+++ b/pkgs/development/python-modules/pyxattr/default.nix
@@ -10,16 +10,21 @@ buildPythonPackage rec {
 
     src = fetchPypi {
       inherit pname version;
-      sha256 = "sha256-e/QM7FrpPdZWEocX29Joz8Ozso2VU214hndslPomeFU=";
+      hash = "sha256-e/QM7FrpPdZWEocX29Joz8Ozso2VU214hndslPomeFU=";
     };
 
+    buildInputs = with pkgs; [
+      attr
+    ];
+
     # IOError: [Errno 95] Operation not supported (expected)
     doCheck = false;
 
-    buildInputs = with pkgs; [ attr ];
-
     meta = with lib; {
-      description = "A Python extension module which gives access to the extended attributes for filesystem objects available in some operating systems";
+      description = "Module which gives access to the extended attributes for filesystem objects available in some operating systems";
+      homepage = "https://github.com/iustin/pyxattr";
+      changelog = "https://github.com/iustin/pyxattr/releases/tag/v${version}";
       license = licenses.lgpl21Plus;
+      maintainers = with maintainers; [ ];
     };
 }
