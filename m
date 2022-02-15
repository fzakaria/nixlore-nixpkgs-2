From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.aiohomekit: 0.6.11 -> 0.7.14
Date: Tue, 15 Feb 2022 12:33:49 +0000
Message-ID: <160157.patch.b1d60769681c@nixpkgs.nixlore.dev>
In-Reply-To: <160157@nixpkgs.nixlore.dev>
References: <160157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160157/commits/b1d60769681cd666904b4803dfee6d2a513517f0
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/aiohomekit/default.nix      | 18 +++++++++++++++---
 1 file changed, 15 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/aiohomekit/default.nix b/pkgs/development/python-modules/aiohomekit/default.nix
index a2c3d182be1c..1bff7065e9a4 100644
--- a/pkgs/development/python-modules/aiohomekit/default.nix
+++ b/pkgs/development/python-modules/aiohomekit/default.nix
@@ -12,16 +12,16 @@
 
 buildPythonPackage rec {
   pname = "aiohomekit";
-  version = "0.6.11";
+  version = "0.7.14";
   format = "pyproject";
 
-  disabled = pythonOlder "3.7";
+  disabled = pythonOlder "3.9";
 
   src = fetchFromGitHub {
     owner = "Jc2k";
     repo = pname;
     rev = version;
-    sha256 = "1rrdzzb2gcl3lc8l5vb99hy2lmdj5723fds2q78n4sf83y93czw7";
+    hash = "sha256-0j0qXIY0E8BobqjYIWGmPlDivkD/FAMJMQHC9GKy5NA=";
   };
 
   nativeBuildInputs = [
@@ -44,6 +44,18 @@ buildPythonPackage rec {
     "tests/test_ip_pairing.py"
   ];
 
+  disabledTests = [
+    # Tests require network access
+    "test_remove_pairing"
+    "test_find_ip_by_device_id"
+    "test_pair"
+    "test_identify"
+    "test_get_accessories"
+    "test_get_characteristic"
+    "test_put_characteristic"
+    "test_list_pairings"
+  ];
+
   pythonImportsCheck = [
     "aiohomekit"
   ];
