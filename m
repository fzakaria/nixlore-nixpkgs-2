From: "Felix Krause" <contact@flyx.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] seafdav: init at 9.0.7
Date: Fri, 06 May 2022 23:14:42 +0000
Message-ID: <171878.patch.6fa5ee6a4d42@nixpkgs.nixlore.dev>
In-Reply-To: <171878@nixpkgs.nixlore.dev>
References: <171878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171878/commits/6fa5ee6a4d420f7c8d8c74f49c0cfb6f42d35a3f
X-GitHub-Login: flyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

WebDAV extension for Seafile server.
Package adds a WSGI application for easy deployment, which is
lacking from upstream sources.
---
 .../networking/seafdav/default.nix            | 54 +++++++++++++++++++
 .../networking/seafdav/seafdav.py             | 24 +++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 3 files changed, 80 insertions(+)
 create mode 100644 pkgs/applications/networking/seafdav/default.nix
 create mode 100644 pkgs/applications/networking/seafdav/seafdav.py

diff --git a/pkgs/applications/networking/seafdav/default.nix b/pkgs/applications/networking/seafdav/default.nix
new file mode 100644
index 000000000000..2b576e7ca01e
--- /dev/null
+++ b/pkgs/applications/networking/seafdav/default.nix
@@ -0,0 +1,54 @@
+{ lib
+, fetchFromGitHub
+, python3
+, makeWrapper
+}:
+python3.pkgs.buildPythonApplication rec {
+  pname = "seafdav";
+  version = "9.0.7";
+
+  src = fetchFromGitHub {
+    owner = "haiwen";
+    repo = "seafdav";
+    rev = "v${version}-server";
+    sha256 = "0jdspxz9cakpx0vipqsqf02llz3w02fjid3kff0kclz9apmyvx55";
+  };
+
+  dontBuild = true; # $out will contain Python sources, no build necessary
+
+  doCheck = false; # disabled because it requires a ccnet environment
+
+  propagatedBuildInputs = with python3.pkgs; [
+    defusedxml
+    future
+    jinja2
+    json5
+    pysearpc
+    python-pam
+    pyyaml
+    six
+    lxml
+    seaserv
+    seafobj
+    sqlalchemy
+    gunicorn
+  ];
+
+  installPhase = ''
+    cp -dr --no-preserve='ownership' . $out/
+    cp ${./seafdav.py} $out/seafdav.py
+  '';
+
+  passthru = {
+    python = python3;
+    pythonPath = python3.pkgs.makePythonPath propagatedBuildInputs;
+  };
+
+  meta = with lib; {
+    description = "Seafile WebDAV Server";
+    homepage = "https://github.com/haiwen/seafdav";
+    license = licenses.mit;
+    maintainers = with maintainers; [ flyx ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/applications/networking/seafdav/seafdav.py b/pkgs/applications/networking/seafdav/seafdav.py
new file mode 100644
index 000000000000..a07128b804af
--- /dev/null
+++ b/pkgs/applications/networking/seafdav/seafdav.py
@@ -0,0 +1,24 @@
+# This is a WSGI application that can be run via GUnicorn.
+#
+# It is unclear why Seafile does not provide this script with seafdav,
+# when a similar script does exist for seahub. The existing server_cli
+# script is not as flexible since it is a Python script that launches
+# GUnicorn (or other WSGI servers) instead of being a consumable
+# WSGI application. For example, server_cli isn't able to bind to a
+# unix socket.
+
+from wsgidav.default_conf import DEFAULT_CONFIG
+from wsgidav.wsgidav_app import WsgiDAVApp
+from wsgidav.server.server_cli import _loadSeafileSettings
+
+import copy, logging
+
+config = copy.deepcopy(DEFAULT_CONFIG)
+
+logging.info("share_name = %s", config.get("share_name"))
+
+# gets us data from seafdav.conf,
+# and sets up the general Seafile configuration.
+_loadSeafileSettings(config)
+
+application = WsgiDAVApp(config)
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9109de155553..bc1a488028a2 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -30300,6 +30300,8 @@ with pkgs;
   scribus_1_5 = libsForQt5.callPackage ../applications/office/scribus/default.nix { };
   scribus = scribus_1_5;
 
+  seafdav = callPackage ../applications/networking/seafdav { };
+
   seafile-client = libsForQt5.callPackage ../applications/networking/seafile-client { };
 
   seahub = callPackage ../applications/networking/seahub { };
