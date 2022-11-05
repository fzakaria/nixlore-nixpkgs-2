From: "Soner Sayakci" <s.sayakci@shopware.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.locustio: init at 2.16.1
Date: Sat, 05 Nov 2022 19:10:34 +0000
Message-ID: <199746.patch.e2ea65de9bd7@nixpkgs.nixlore.dev>
In-Reply-To: <199746@nixpkgs.nixlore.dev>
References: <199746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199746/commits/e2ea65de9bd7c45d60a102bcaa01676506fd3098
X-GitHub-Login: shyim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/locust/default.nix         | 44 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +-
 2 files changed, 45 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/development/python-modules/locust/default.nix

diff --git a/pkgs/development/python-modules/locust/default.nix b/pkgs/development/python-modules/locust/default.nix
new file mode 100644
index 000000000000..a2f28a4af8f8
--- /dev/null
+++ b/pkgs/development/python-modules/locust/default.nix
@@ -0,0 +1,44 @@
+{ lib
+, buildPythonPackage
+, python3Packages
+, fetchFromGitHub
+}:
+
+buildPythonPackage rec {
+  pname = "locust";
+  version = "2.16.1";
+  format = "pyproject";
+
+  src = fetchFromGitHub {
+    owner = "locustio";
+    repo = "locust";
+    rev = version;
+    hash = "sha256-MKFzEFpDkD8e+ENZN0GAWYipPK9A4SCZZRHG5/5UaNM=";
+  };
+
+  patchPhase = ''
+     echo 'version = "${version}"' > locust/_version.py
+  '';
+
+  propagatedBuildInputs = with python3Packages; [
+    requests
+    flask-basicauth
+    flask-cors
+    msgpack
+    gevent
+    pyzmq
+    roundrobin
+    geventhttpclient
+    psutil
+    typing-extensions
+    configargparse
+    setuptools
+  ];
+
+  meta = with lib; {
+    description = "A load testing tool";
+    homepage = "https://locust.io/";
+    license = licenses.mit;
+    maintainers = with maintainers; [ shyim ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 78754d64c1b5..90ed03dc8321 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6121,7 +6121,7 @@ self: super: with self; {
 
   lockfile = callPackage ../development/python-modules/lockfile { };
 
-  locustio = callPackage ../development/python-modules/locustio { };
+  locust = callPackage ../development/python-modules/locust { };
 
   log-symbols = callPackage ../development/python-modules/log-symbols { };
 
