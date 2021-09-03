From: "Tom Fitzhenry" <tom@tom-fitzhenry.me.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] add cast_control
Date: Fri, 03 Sep 2021 02:12:43 +0000
Message-ID: <136540.patch.e76a31d964ae@nixpkgs.nixlore.dev>
In-Reply-To: <136540@nixpkgs.nixlore.dev>
References: <136540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136540/commits/e76a31d964ae056b4fe1fddb879043143f2f155a
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../video/cast_control/default.nix            | 31 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 33 insertions(+)
 create mode 100644 pkgs/applications/video/cast_control/default.nix

diff --git a/pkgs/applications/video/cast_control/default.nix b/pkgs/applications/video/cast_control/default.nix
new file mode 100644
index 000000000000..ff2ea52eae13
--- /dev/null
+++ b/pkgs/applications/video/cast_control/default.nix
@@ -0,0 +1,31 @@
+{ lib
+, python3
+}:
+with python3.pkgs; buildPythonApplication rec {
+  pname = "cast_control";
+  version = "0.11.4";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "1gsznsd9w8pvbrny0x41wsblgllknvrhcrz3qg1jn7f98phkixas";
+  };
+
+  # No tests included
+  #doCheck = false;
+
+  propagatedBuildInputs = [
+    aiopath
+    appdirs
+    click
+    daemons
+    mpris-server
+    PyChromecast
+  ];
+
+  meta = with lib; {
+    homepage = "https://github.com/alexdelorenzo/cast_control/";
+    description = "Control Chromecasts from Linux and D-Bus";
+    license = licenses.agpl3Plus;
+    maintainers = with maintainers; [ tomfitzhenry ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ee8b9b9e3d25..bbacbbc90359 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -217,6 +217,8 @@ with pkgs;
 
   buildMaven = callPackage ../build-support/build-maven.nix {};
 
+  cast_control = callPackage ../applications/video/cast_control { };
+
   castget = callPackage ../applications/networking/feedreaders/castget { };
 
   castxml = callPackage ../development/tools/castxml {
