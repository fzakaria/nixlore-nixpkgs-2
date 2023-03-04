From: "Sam Nystrom" <samuel.l.nystrom@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] someblocks: init at 1.0.1
Date: Sat, 04 Mar 2023 18:07:34 +0000
Message-ID: <219543.patch.2bcbc6732730@nixpkgs.nixlore.dev>
In-Reply-To: <219543@nixpkgs.nixlore.dev>
References: <219543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219543/commits/2bcbc67327304f7fffd75c7a78df799fd754b606
X-GitHub-Login: samnystrom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix               |  6 ++++
 pkgs/applications/misc/someblocks/default.nix | 35 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 3 files changed, 43 insertions(+)
 create mode 100644 pkgs/applications/misc/someblocks/default.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index fbc70ed3f94d..b909d070028f 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -14219,6 +14219,12 @@
     githubId = 1694705;
     name = "Sam Stites";
   };
+  stonks3141 = {
+    email = "sam@samnystrom.dev";
+    github = "Stonks3141";
+    githubId = 82178396;
+    name = "Sam Nystrom";
+  };
   strager = {
     email = "strager.nds@gmail.com";
     github = "strager";
diff --git a/pkgs/applications/misc/someblocks/default.nix b/pkgs/applications/misc/someblocks/default.nix
new file mode 100644
index 000000000000..77f6080bbd0b
--- /dev/null
+++ b/pkgs/applications/misc/someblocks/default.nix
@@ -0,0 +1,35 @@
+{ lib, stdenv, fetchFromSourcehut, writeText, patches ? [ ], conf ? null }:
+stdenv.mkDerivation rec {
+  pname = "someblocks";
+  version = "1.0.1";
+
+  src = fetchFromSourcehut {
+    owner = "~raphi";
+    repo = "someblocks";
+    rev = version;
+    sha256 = "sha256-pUdiEyhqLx3aMjN0D0y0ykeXF3qjJO0mM8j1gLIf+ww=";
+  };
+
+  inherit patches;
+  postPatch =
+    let
+      configFile =
+        if lib.isDerivation conf || builtins.isPath conf
+        then conf else writeText "blocks.def.h" conf;
+    in
+    lib.optionalString (conf != null) "cp ${configFile} blocks.def.h";
+
+  dontConfigure = true;
+
+  NIX_CFLAGS_COMPILE = [ "-Wno-unused-result" ];
+
+  installFlags = [ "PREFIX=$(out)" ];
+
+  meta = with lib; {
+    description = "Modular status bar for somebar, based on dwmblocks";
+    homepage = "https://sr.ht/~raphi/someblocks";
+    license = licenses.isc;
+    maintainers = with maintainers; [ stonks3141 ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8086a44fe793..45e97d2314c2 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12289,6 +12289,8 @@ with pkgs;
 
   somebar = callPackage ../applications/misc/somebar { };
 
+  someblocks = callPackage ../applications/misc/someblocks { };
+
   spacebar = callPackage ../os-specific/darwin/spacebar {
     inherit (darwin.apple_sdk.frameworks)
       Carbon Cocoa ScriptingBridge SkyLight;
