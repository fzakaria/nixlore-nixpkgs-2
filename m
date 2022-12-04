From: "Ben Wolsieffer" <benwolsieffer@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] buildbot: add www-react plugin
Date: Sun, 04 Dec 2022 19:06:33 +0000
Message-ID: <204520.patch.045c2a467a48@nixpkgs.nixlore.dev>
In-Reply-To: <204520@nixpkgs.nixlore.dev>
References: <204520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204520/commits/045c2a467a48441da5448eb52597dcd7fbc07d43
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Buildbot 3.7.0 includes an experimental React based web UI that will eventually
replace the existing AngularJS UI.
---
 .../python-modules/buildbot/plugins.nix       | 27 +++++++++++++++++++
 .../python-modules/buildbot/update.sh         |  1 +
 pkgs/top-level/python-packages.nix            |  9 ++++++-
 3 files changed, 36 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/buildbot/plugins.nix b/pkgs/development/python-modules/buildbot/plugins.nix
index 4aee37e102ca..b0e913934564 100644
--- a/pkgs/development/python-modules/buildbot/plugins.nix
+++ b/pkgs/development/python-modules/buildbot/plugins.nix
@@ -28,6 +28,33 @@
     };
   };
 
+  www-react = buildPythonPackage rec {
+    pname = "buildbot-www-react";
+    inherit (buildbot-pkg) version;
+
+    src = fetchPypi {
+      inherit pname version;
+      hash = "sha256-KxISRflN8hQG49Jia3nxFcu1J2vBz7QwX3zH2RmdtKQ=";
+    };
+
+    # Remove unneccessary circular dependency on buildbot
+    postPatch = ''
+      sed -i "s/'buildbot'//" setup.py
+    '';
+
+    buildInputs = [ buildbot-pkg ];
+
+    # No tests
+    doCheck = false;
+
+    meta = with lib; {
+      homepage = "https://buildbot.net/";
+      description = "Buildbot UI (React)";
+      maintainers = with maintainers; [ ryansydnor lopsided98 ];
+      license = licenses.gpl2Only;
+    };
+  };
+
   console-view = buildPythonPackage rec {
     pname = "buildbot-console-view";
     inherit (buildbot-pkg) version;
diff --git a/pkgs/development/python-modules/buildbot/update.sh b/pkgs/development/python-modules/buildbot/update.sh
index 3406f05db3e8..096ffb4af3a7 100755
--- a/pkgs/development/python-modules/buildbot/update.sh
+++ b/pkgs/development/python-modules/buildbot/update.sh
@@ -6,6 +6,7 @@ nix-update python3Packages.buildbot
 nix-update --version=skip python3Packages.buildbot-worker
 nix-update --version=skip python3Packages.buildbot-pkg
 nix-update --version=skip python3Packages.buildbot-plugins.www
+nix-update --version=skip python3Packages.buildbot-plugins.www-react
 nix-update --version=skip python3Packages.buildbot-plugins.console-view
 nix-update --version=skip python3Packages.buildbot-plugins.waterfall-view
 nix-update --version=skip python3Packages.buildbot-plugins.grid-view
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 0b9ac35ef5fb..e62c9bf68e60 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1448,7 +1448,14 @@ self: super: with self; {
 
   buildbot-ui = self.buildbot.withPlugins (with self.buildbot-plugins; [ www ]);
 
-  buildbot-full = self.buildbot.withPlugins (with self.buildbot-plugins; [ www console-view waterfall-view grid-view wsgi-dashboards ]);
+  buildbot-full = self.buildbot.withPlugins (with self.buildbot-plugins; [
+    www
+    www-react
+    console-view
+    waterfall-view
+    grid-view
+    wsgi-dashboards
+  ]);
 
   buildbot-pkg = callPackage ../development/python-modules/buildbot/pkg.nix { };
 
