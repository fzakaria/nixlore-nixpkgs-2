From: "linsui" <linsui555@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] biliass: 1.3.5 -> 1.3.7
Date: Tue, 20 Dec 2022 10:35:44 +0000
Message-ID: <206987.patch.22c3f220abbe@nixpkgs.nixlore.dev>
In-Reply-To: <206987@nixpkgs.nixlore.dev>
References: <206987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206987/commits/22c3f220abbe9ebd6798f010436accd11e71bb90
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/biliass/default.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/biliass/default.nix b/pkgs/development/python-modules/biliass/default.nix
index 617b87bc12f1..bd7d1ccf425d 100644
--- a/pkgs/development/python-modules/biliass/default.nix
+++ b/pkgs/development/python-modules/biliass/default.nix
@@ -7,14 +7,18 @@
 
 buildPythonPackage rec {
   pname = "biliass";
-  version = "1.3.5";
-  disabled = pythonOlder "3.6";
+  version = "1.3.7";
+  disabled = pythonOlder "3.7";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "sha256-kgoQUX2l5YENEozcnfluwvcAO1ZSxlfHPVIa9ABW6IU=";
+    sha256 = "sha256-P7K3bt8MXD6HoJ7duQ9lG99yj0lVwn9SqEEC/TUudK4=";
   };
 
+  postPatch = ''
+    sed -i -e 's/4.21.9/4.21.8/' setup.py
+  '';
+
   propagatedBuildInputs = [ protobuf ];
 
   pythonImportsCheck = [ "biliass" ];
