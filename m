From: "Arnout Engelen" <arnout@bzzt.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dunnart: init at 2016-02-02
Date: Fri, 13 Nov 2020 13:49:39 +0000
Message-ID: <103699.patch.4f274a86e7a1@nixpkgs.nixlore.dev>
In-Reply-To: <103699@nixpkgs.nixlore.dev>
References: <103699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103699/commits/4f274a86e7a1939600a1252f9455c1f71aa422f0
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../applications/graphics/dunnart/default.nix | 34 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 36 insertions(+)
 create mode 100644 pkgs/applications/graphics/dunnart/default.nix

diff --git a/pkgs/applications/graphics/dunnart/default.nix b/pkgs/applications/graphics/dunnart/default.nix
new file mode 100644
index 000000000000..4ed53b94753a
--- /dev/null
+++ b/pkgs/applications/graphics/dunnart/default.nix
@@ -0,0 +1,34 @@
+{ mkDerivation
+, fetchFromGitHub
+, lib
+, qtbase
+, qtsvg
+, qmake
+, wrapQtAppsHook
+}:
+
+mkDerivation {
+  pname = "dunnart";
+  version = "2016-02-02";
+
+  src = fetchFromGitHub {
+    owner = "mjwybrow";
+    repo = "dunnart";
+    rev = "af43b7c9acc16c83c72684959c9b643b84633b0f";
+    sha256 = "1pa359dv6lb6mfxdl2c2vsfz0y7g8w8xngzr9hi4a7fjr08ipn21";
+  };
+
+  nativeBuildInputs = [ qmake wrapQtAppsHook ];
+
+  buildInputs = [
+    qtsvg
+  ];
+
+  meta = with lib; {
+    description = "Constraint-based diagram editor";
+    # TODO add license
+    maintainers = [ maintainers.raboof ];
+    # OSX not tested
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5b0985e78393..41abbc717b98 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -190,6 +190,8 @@ in
 
   deadcode = callPackage ../development/tools/deadcode { };
 
+  dunnart = libsForQt5.callPackage ../applications/graphics/dunnart { };
+
   eclipse-mat = callPackage ../development/tools/eclipse-mat { };
 
   glade = callPackage ../development/tools/glade { };
