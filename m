From: "Johannes Arnold" <johannes.arnold@stud.uni-hannover.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wallgen: init at unstable-2021-02-21
Date: Fri, 23 Apr 2021 13:23:28 +0000
Message-ID: <120340.patch.64f937fa2af1@nixpkgs.nixlore.dev>
In-Reply-To: <120340@nixpkgs.nixlore.dev>
References: <120340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120340/commits/64f937fa2af1c7b4337e48b29bb2b1e609d7f29a
X-GitHub-Login: j0hax
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/wallgen/default.nix | 32 ++++++++++++++++++++++
 pkgs/top-level/all-packages.nix            |  2 ++
 2 files changed, 34 insertions(+)
 create mode 100644 pkgs/applications/misc/wallgen/default.nix

diff --git a/pkgs/applications/misc/wallgen/default.nix b/pkgs/applications/misc/wallgen/default.nix
new file mode 100644
index 000000000000..7df2a3f05039
--- /dev/null
+++ b/pkgs/applications/misc/wallgen/default.nix
@@ -0,0 +1,32 @@
+{ lib, buildPythonApplication, fetchFromGitHub, pillow, click, cython, scipy, flask, gevent, numpy, scikitimage, loguru }:
+
+buildPythonApplication rec {
+  pname = "wallgen";
+  version = "unstable-2021-02-21";
+
+  src = fetchFromGitHub {
+    owner = "SubhrajitPrusty";
+    repo = "wallgen";
+    rev = "cf9cfbd35d6c54fc3679833784ebbdc85e3a5aea";
+    sha256 = "sha256-OdJiecevw2rSzotcmARil/YQZgHoBrtPBKjrDv4e1qE=";
+  };
+
+  propagatedBuildInputs = [
+    pillow
+    click
+    cython
+    scipy
+    flask
+    gevent
+    numpy
+    scikitimage
+    loguru
+  ];
+
+  meta = with lib; {
+    maintainers = with maintainers; [ j0hax ];
+    description = "Generate HQ poly wallpapers";
+    homepage = "https://github.com/SubhrajitPrusty/wallgen";
+    license = licenses.mit;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 75dc83b72562..8b47e82a502d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -30623,6 +30623,8 @@ in
 
   wacomtablet = libsForQt5.callPackage ../tools/misc/wacomtablet { };
 
+  wallgen = python3Packages.callPackage ../applications/misc/wallgen { };
+
   wasmer = callPackage ../development/interpreters/wasmer { };
 
   yabasic = callPackage ../development/interpreters/yabasic { };
