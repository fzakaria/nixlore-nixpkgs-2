From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] atuin-graph: init at 1.1.0
Date: Tue, 23 May 2023 15:45:34 +0000
Message-ID: <233636.patch.1111111a7a87@nixpkgs.nixlore.dev>
In-Reply-To: <233636@nixpkgs.nixlore.dev>
References: <233636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233636/commits/1111111a7a87cbe83c29b33908b9345fbcb008c5
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/atuin-graph/default.nix | 70 +++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix         |  2 +
 2 files changed, 72 insertions(+)
 create mode 100644 pkgs/tools/misc/atuin-graph/default.nix

diff --git a/pkgs/tools/misc/atuin-graph/default.nix b/pkgs/tools/misc/atuin-graph/default.nix
new file mode 100644
index 000000000000..1247b6b87a77
--- /dev/null
+++ b/pkgs/tools/misc/atuin-graph/default.nix
@@ -0,0 +1,70 @@
+{ lib
+, python311
+, fetchFromGitHub
+}:
+
+with python311.pkgs;
+
+buildPythonApplication rec {
+  pname = "atuin-graph";
+  version = "1.1.0";
+  format = "pyproject";
+
+  src = fetchFromGitHub {
+    owner = "tieum";
+    repo = "atuin-graph";
+    rev = "v${version}";
+    hash = "sha256-d+mQHU0EMTxcYuNAxl4hwm8htUCRodjY1U8h5n3Sq30=";
+  };
+
+  postPatch = ''
+    sed -i pyproject.toml \
+      -e 's/~=[^"]*//g' \
+      -e 's/psycopg2-binary/psycopg2/'
+  '';
+
+  SETUPTOOLS_SCM_PRETEND_VERSION = version;
+
+  nativeBuildInputs = [
+    hatch-vcs
+    hatchling
+  ];
+
+  propagatedBuildInputs = [
+    blinker
+    calplot
+    click
+    contourpy
+    cycler
+    flask
+    fonttools
+    greenlet
+    itsdangerous
+    jinja2
+    kiwisolver
+    markupsafe
+    matplotlib
+    numpy
+    packaging
+    pandas
+    pillow
+    psycopg2
+    pyparsing
+    python-dateutil
+    pytz
+    six
+    sqlalchemy
+    typing-extensions
+    tzdata
+    werkzeug
+  ];
+
+  pythonImportsCheck = [ "atuin_graph" ];
+
+  meta = with lib; {
+    description = "Activity graph for atuin";
+    homepage = "https://github.com/tieum/atuin-graph";
+    license = licenses.mit;
+    maintainers = with maintainers; [ SuperSandro2000 ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c4256e10f7f0..eeea4690f737 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -280,6 +280,8 @@ with pkgs;
     inherit (darwin.apple_sdk.frameworks) Security SystemConfiguration;
   };
 
+  atuin-graph = callPackage ../tools/misc/atuin-graph { };
+
   automatic-timezoned = callPackage ../tools/system/automatic-timezoned { };
 
   cve = with python3Packages; toPythonApplication cvelib;
