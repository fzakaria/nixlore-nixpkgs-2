From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.sip4: flatten pythonImportsCheck
Date: Sun, 13 Dec 2026 05:39:32 +0000
Message-ID: <601703.patch.dbe4cf71992d@nixpkgs.nixlore.dev>
In-Reply-To: <601703@nixpkgs.nixlore.dev>
References: <601703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601703/commits/dbe4cf71992d912a4b93470359c9cd724b08f8a5
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/sip/4.x.nix | 7 ++-----
 1 file changed, 2 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/sip/4.x.nix b/pkgs/development/python-modules/sip/4.x.nix
index fab054394bb2..fe1691a47857 100644
--- a/pkgs/development/python-modules/sip/4.x.nix
+++ b/pkgs/development/python-modules/sip/4.x.nix
@@ -46,16 +46,13 @@ buildPythonPackage rec {
 
   enableParallelBuilding = true;
 
-  pythonImportsCheck = [
+  pythonImportsCheck =
     # https://www.riverbankcomputing.com/pipermail/pyqt/2023-January/045094.html
     # the import check for "sip" will fail, as it segfaults as the interpreter is shutting down.
     # This is an upstream bug with sip4 on python3.12, and happens in the ubuntu packages version as well.
     # As the package works fine until exit, just remove the import check for now.
     # See discussion at https://github.com/NixOS/nixpkgs/pull/327976#discussion_r1706488319
-    (lib.optional (pythonOlder "3.12") sip-module)
-
-    "sipconfig"
-  ];
+    lib.optional (pythonOlder "3.12") sip-module ++ [ "sipconfig" ];
 
   meta = {
     description = "Creates C++ bindings for Python modules";
