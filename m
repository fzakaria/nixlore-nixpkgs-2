From: "Ryan Housand" <rhousand@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] swiftlinit: init at 0.52.4
Date: Fri, 18 Aug 2023 21:11:09 +0000
Message-ID: <250032.patch.8222d3c94deb@nixpkgs.nixlore.dev>
In-Reply-To: <250032@nixpkgs.nixlore.dev>
References: <250032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250032/commits/8222d3c94deb187f0b60740a3796e46c5a80e734
X-GitHub-Login: rhousand
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/swiftlint/default.nix | 27 ++++++++++++++++++++
 pkgs/top-level/all-packages.nix              |  2 ++
 2 files changed, 29 insertions(+)
 create mode 100644 pkgs/development/tools/swiftlint/default.nix

diff --git a/pkgs/development/tools/swiftlint/default.nix b/pkgs/development/tools/swiftlint/default.nix
new file mode 100644
index 000000000000..6651dfe43f6b
--- /dev/null
+++ b/pkgs/development/tools/swiftlint/default.nix
@@ -0,0 +1,27 @@
+{ stdenv, lib, fetchzip }:
+
+stdenv.mkDerivation rec {
+  pname = "swiftlint";
+  version = "0.52.4";
+
+  src = fetchzip {
+    url = "https://github.com/realm/SwiftLint/releases/download/${version}/SwiftLintBinary-macos.artifactbundle.zip";
+    hash = "sha256-MEbWpNfJcAgQVwl0+B1Tf8y7yalYYCr6wG/S+L8a5dM=";
+  };
+
+  dontConfigure = true;
+  dontBuild = true;
+
+  installPhase = ''
+    install -m755 -D ./swiftlint-${version}-macos/bin/swiftlint $out/bin/swiftlint
+  '';
+  
+  meta = with lib; {
+    description = "A tool to enforce Swift style and conventions";
+    homepage = "https://github.com/realm/SwiftLint";
+    license = licenses.mit;
+    maintainers = with maintainers; [ rhousand ];
+    platforms = platforms.darwin;
+    hydraPlatforms = [];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1a02f74f1b7c..0b551255412b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -20095,6 +20095,8 @@ with pkgs;
 
   swiftformat = callPackage ../development/tools/swiftformat { };
 
+  swiftlint = callPackage ../development/tools/swiftlint { };
+  
   symfony-cli = callPackage ../development/tools/symfony-cli { };
 
   swiftshader = callPackage ../development/libraries/swiftshader { stdenv = gcc10StdenvCompat; };
