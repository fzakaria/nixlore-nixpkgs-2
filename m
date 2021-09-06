From: "Charlie Hanley" <charles.scott.hanley+git@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/12] sipclients3: init at 5.2.3
Date: Mon, 06 Sep 2021 19:13:17 +0000
Message-ID: <136924.patch.c52fc3a74da3@nixpkgs.nixlore.dev>
In-Reply-To: <136924@nixpkgs.nixlore.dev>
References: <136924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136924/commits/c52fc3a74da3f09a5c7c34001a6cd2c9b0d3e0ca
X-GitHub-Login: charlieshanley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/sipclients3/default.nix | 36 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 38 insertions(+)
 create mode 100644 pkgs/tools/networking/sipclients3/default.nix

diff --git a/pkgs/tools/networking/sipclients3/default.nix b/pkgs/tools/networking/sipclients3/default.nix
new file mode 100644
index 000000000000..36fc4cde6de8
--- /dev/null
+++ b/pkgs/tools/networking/sipclients3/default.nix
@@ -0,0 +1,36 @@
+{ lib, python3, fetchdarcs }:
+
+python3.pkgs.buildPythonApplication rec {
+  pname = "sipclients3";
+  version = "5.2.3";
+
+  src = fetchdarcs {
+    url = "http://devel.ag-projects.com/repositories/sipclients3";
+    rev = version;
+    sha256 = "sha256-ejx9/+EGWoQ5/J147YX1tK+l00uzgKTOxIYmz2o4j6c=";
+  };
+
+  propagatedBuildInputs = with python3.pkgs; [
+    python3-application
+    python3-eventlib
+    python3-sipsimple
+    requests
+    twisted
+    zope_interface
+  ];
+
+  pythonImportsCheck = [ "sipclient" "sipclient.configuration" ];
+
+  meta = with lib; {
+    homepage = "https://sipsimpleclient.org/testing/";
+    description = "SIP SIMPLE Command Line Clients";
+    longDescription = ''
+      This package contains Command Line Clients for testing SIP SIMPLE client
+      SDK from http://sipsimpleclient.org. They demonstrate the SDK capabilities
+      and can be used as examples or for testing purposes.
+    '';
+    license = licenses.gpl3Plus;
+    platforms = platforms.unix;
+    maintainers = with maintainers; [ chanley ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e2e006407a7a..827df7e9a538 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9057,6 +9057,8 @@ with pkgs;
 
   simplescreenrecorder = libsForQt5.callPackage ../applications/video/simplescreenrecorder { };
 
+  sipclients3 = callPackage ../tools/networking/sipclients3 { };
+
   sipsak = callPackage ../tools/networking/sipsak { };
 
   sipvicious = python3Packages.callPackage ../tools/security/sipvicious { };
