From: "Mario Rodas" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] scdl: init at 2.7.2
Date: Tue, 26 Jul 2022 11:44:45 +0000
Message-ID: <182961.patch.27a02db5844e@nixpkgs.nixlore.dev>
In-Reply-To: <182961@nixpkgs.nixlore.dev>
References: <182961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182961/commits/27a02db5844efce87a03b26fa7f9abd9461a18b4
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/scdl/default.nix | 33 ++++++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix  |  2 ++
 2 files changed, 35 insertions(+)
 create mode 100644 pkgs/tools/misc/scdl/default.nix

diff --git a/pkgs/tools/misc/scdl/default.nix b/pkgs/tools/misc/scdl/default.nix
new file mode 100644
index 000000000000..5f9cb2e3afb3
--- /dev/null
+++ b/pkgs/tools/misc/scdl/default.nix
@@ -0,0 +1,33 @@
+{ lib, python3Packages }:
+
+python3Packages.buildPythonApplication rec {
+  pname = "scdl";
+  version = "2.7.2";
+
+  src = python3Packages.fetchPypi {
+    inherit pname version;
+    sha256 = "7d6212591a5bccf017424f732535475fb9ae3bab26a4fb5bc36064962d33f8e0";
+  };
+
+  propagatedBuildInputs = with python3Packages; [
+    docopt
+    mutagen
+    termcolor
+    requests
+    clint
+    pathvalidate
+    soundcloud-v2
+  ];
+
+  # No tests in repository
+  doCheck = false;
+
+  pythonImportsCheck = [ "scdl" ];
+
+  meta = with lib; {
+    description = "Download Music from Souncloud";
+    homepage = "https://github.com/flyingrub/scdl";
+    license = licenses.gpl2Only;
+    maintainers = with maintainers; [ marsam ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7820cc6b4d0e..7a4c7d63f4bd 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10441,6 +10441,8 @@ with pkgs;
 
   scanbd = callPackage ../tools/graphics/scanbd { };
 
+  scdl = callPackage ../tools/misc/scdl { };
+
   scdoc = callPackage ../tools/typesetting/scdoc { };
 
   scmpuff = callPackage ../applications/version-management/git-and-tools/scmpuff { };
