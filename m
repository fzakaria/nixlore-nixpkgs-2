From: "Evils" <evils.devils@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] plover.plugins-manager: init at 0.6.1
Date: Sat, 17 Apr 2021 12:17:03 +0000
Message-ID: <119702.patch.1c92776a73ca@nixpkgs.nixlore.dev>
In-Reply-To: <119702@nixpkgs.nixlore.dev>
References: <119702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119702/commits/1c92776a73ca4fe50947e22769adf902374531e6
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/plover/default.nix | 34 ++++++++++++++++++++++-
 1 file changed, 33 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/plover/default.nix b/pkgs/applications/misc/plover/default.nix
index 9a45933bfcd0..e35c8f570077 100644
--- a/pkgs/applications/misc/plover/default.nix
+++ b/pkgs/applications/misc/plover/default.nix
@@ -4,7 +4,7 @@
 , wmctrl, qtbase, mkDerivationWith
 }:
 
-{
+rec {
   stable = with python27Packages; buildPythonPackage rec {
     pname = "plover";
     version = "3.1.1";
@@ -63,4 +63,36 @@
       makeWrapperArgs+=("''${qtWrapperArgs[@]}")
     '';
   };
+
+  plugins-manager = with python3Packages; buildPythonPackage rec {
+    pname = "plover-plugins-manager";
+    version = "0.6.1";
+
+    src = fetchFromGitHub {
+      owner = "benoit-pierre";
+      repo = "plover_plugins_manager";
+      rev = version;
+      sha256 = "sha256-7OyGmSwOvoqwbBgXdfUUmwvjszUNRPlD4XyBeJ29vBg=";
+    };
+
+    propagatedBuildInputs = [
+      # plover.dev
+      dev
+
+      pip pkginfo pygments
+      readme_renderer requests
+      requests-cache requests-futures
+      setuptools wheel
+    ];
+
+    # tests try to instantiate a virtualenv and lack permission
+    doCheck = false;
+
+    meta = with lib; {
+      description = "OpenSteno Plover stenography software plugin manager";
+      homepage = "https://github.com/benoit-pierre/plover_plugins_manager";
+      license = licenses.gpl2Plus;
+      maintainers = with maintainers; [ evils ];
+    };
+  };
 }
