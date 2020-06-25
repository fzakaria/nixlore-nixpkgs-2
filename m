From: "Lucas Lin" <lucaslin111@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pythonPackages.frameioclient: init at 0.7.5
Date: Thu, 25 Jun 2020 05:59:47 +0000
Message-ID: <91464.patch.8383e2638567@nixpkgs.nixlore.dev>
In-Reply-To: <91464@nixpkgs.nixlore.dev>
References: <91464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91464/commits/8383e26385672a09a8d9110e47a732f394232397
X-GitHub-Login: DrFacepalm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/frameioclient/default.nix  | 32 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 34 insertions(+)
 create mode 100644 pkgs/development/python-modules/frameioclient/default.nix

diff --git a/pkgs/development/python-modules/frameioclient/default.nix b/pkgs/development/python-modules/frameioclient/default.nix
new file mode 100644
index 000000000000..6fcd05bf828e
--- /dev/null
+++ b/pkgs/development/python-modules/frameioclient/default.nix
@@ -0,0 +1,32 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, pythonOlder
+, requests
+, urllib3
+, importlib-metadata
+}:
+
+buildPythonPackage rec {
+  pname = "frameioclient";
+  version = "0.7.5";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "3ec2dd0be305a6249f365b23210ec8f554288752899bceae82c133264c720092";
+  };
+
+  propagatedBuildInputs = [
+    requests
+    urllib3 ] ++ lib.optionals (pythonOlder "3.8") [
+    importlib-metadata
+  ];
+
+    meta = with lib; {
+      description = "Python library for to interface with frame.io's restful api";
+      homepage = "https://github.com/Frameio/python-frameio-client";
+      license = licenses.bsd3;
+      platforms = platforms.all;
+      maintainers = with maintainers; [ drfacepalm ];
+    };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 0a3cbae305cd..a16915eb085a 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2887,6 +2887,8 @@ in {
 
   fpylll = callPackage ../development/python-modules/fpylll { };
 
+  frameioclient = callPackage ../development/python-modules/frameioclient { };
+  
   fritzconnection = callPackage ../development/python-modules/fritzconnection { };
 
   frozendict = callPackage ../development/python-modules/frozendict { };
