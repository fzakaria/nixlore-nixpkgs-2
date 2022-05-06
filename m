From: "Felix Krause" <contact@flyx.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] seafobj: init at 9.0.7
Date: Fri, 06 May 2022 23:14:41 +0000
Message-ID: <171878.patch.45ed435306d8@nixpkgs.nixlore.dev>
In-Reply-To: <171878@nixpkgs.nixlore.dev>
References: <171878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171878/commits/45ed435306d8e582ad05bc17bbd491bd8c28b258
X-GitHub-Login: flyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Python module required for the Seafile WebDAV extension
---
 .../python-modules/seafobj/default.nix        | 46 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 48 insertions(+)
 create mode 100644 pkgs/development/python-modules/seafobj/default.nix

diff --git a/pkgs/development/python-modules/seafobj/default.nix b/pkgs/development/python-modules/seafobj/default.nix
new file mode 100644
index 000000000000..7c18462a4af6
--- /dev/null
+++ b/pkgs/development/python-modules/seafobj/default.nix
@@ -0,0 +1,46 @@
+{ lib
+, fetchFromGitHub
+, buildPythonPackage
+, boto3
+, coverage
+, future
+, mock
+, nose
+, python
+}:
+buildPythonPackage rec {
+  pname = "seafobj";
+  version = "9.0.7";
+
+  src = fetchFromGitHub {
+    owner = "haiwen";
+    repo = "seafobj";
+    rev = "v${version}-server";
+    sha256 = "04vn75x4yx3lcvll69q4q0g4gbqlc4w7047x7hxan1zramjmdxfg";
+  };
+
+  dontBuild = true; # $out will contain Python sources, no build necessary
+
+  checkInputs = [ coverage mock nose boto3 ];
+
+  checkPhase = ''
+    runHook preCheck
+    PYTHONPATH=$PYTHONPATH:seafobj ${python.interpreter} run_test.py --storage fs
+    runHook postCheck
+  '';
+
+  installPhase = ''
+    runHook preInstall
+    dest="$out/${python.sitePackages}"
+    mkdir -p $dest
+    cp -dr --no-preserve='ownership' seafobj $dest/
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    homepage = "https://github.com/haiwen/seafobj";
+    description = "Python library for accessing seafile data model";
+    maintainers = with maintainers; [ flyx ];
+    license = licenses.asl20;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 6f90e3ca8388..20d2bed2920d 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9679,6 +9679,8 @@ in {
 
   seabreeze = callPackage ../development/python-modules/seabreeze { };
 
+  seafobj = callPackage ../development/python-modules/seafobj { };
+
   seaserv = toPythonModule (pkgs.seafile-server.override {
     python3 = self.python;
   });
