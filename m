From: "happysalada" <raphael@megzari.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nushellPlugins.query: init at 0.78.0
Date: Wed, 05 Apr 2023 15:38:21 +0000
Message-ID: <224835.patch.a475f5a30f6b@nixpkgs.nixlore.dev>
In-Reply-To: <224835@nixpkgs.nixlore.dev>
References: <224835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224835/commits/a475f5a30f6b682f9d357857ca44e86d0ceaeae3
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/shells/nushell/plugins/default.nix |  5 ++++
 pkgs/shells/nushell/plugins/query.nix   | 35 +++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix         |  4 +++
 3 files changed, 44 insertions(+)
 create mode 100644 pkgs/shells/nushell/plugins/default.nix
 create mode 100644 pkgs/shells/nushell/plugins/query.nix

diff --git a/pkgs/shells/nushell/plugins/default.nix b/pkgs/shells/nushell/plugins/default.nix
new file mode 100644
index 000000000000..ad0e0f996a50
--- /dev/null
+++ b/pkgs/shells/nushell/plugins/default.nix
@@ -0,0 +1,5 @@
+{ lib, newScope, IOKit, CoreFoundation }:
+
+lib.makeScope newScope (self: with self; {
+  query = callPackage ./query.nix { inherit IOKit CoreFoundation; };
+})
diff --git a/pkgs/shells/nushell/plugins/query.nix b/pkgs/shells/nushell/plugins/query.nix
new file mode 100644
index 000000000000..fb9ee11cba38
--- /dev/null
+++ b/pkgs/shells/nushell/plugins/query.nix
@@ -0,0 +1,35 @@
+{ stdenv
+, lib
+, rustPlatform
+, nushell
+, nix-update-script
+, IOKit
+, CoreFoundation
+}:
+
+let
+  pname = "nushell_plugin_query";
+in
+rustPlatform.buildRustPackage {
+  inherit pname;
+  version = nushell.version;
+
+  src = nushell.src;
+
+  cargoHash = "sha256-tHTAz3/4EihdVGXAePCmcOUOjeaqjrY6fIESOGcCW/8=";
+
+  buildInputs = lib.optionals stdenv.isDarwin [ IOKit CoreFoundation ];
+
+  cargoBuildFlags = [ "--package nu_plugin_query" ];
+
+  # compilation fails with a missing symbol
+  doCheck = false;
+
+  meta = with lib; {
+    description = "A Nushell plugin to query JSON, XML, and various web data";
+    homepage = "https://github.com/nushell/nushell/tree/main/crates/nu_plugin_query";
+    license = licenses.mpl20;
+    maintainers = with maintainers; [ happysalada ];
+    platforms = with platforms; all;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 0ccad6f3ac12..c310ecf86340 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -26809,6 +26809,10 @@ with pkgs;
 
   nu_scripts = callPackage ../shells/nushell/nu_scripts { };
 
+  nushellPlugins = callPackage ../shells/nushell/plugins {
+    inherit (darwin.apple_sdk_11_0.frameworks) IOKit CoreFoundation;
+  };
+
   nettools = if stdenv.isLinux
     then callPackage ../os-specific/linux/net-tools { }
     else unixtools.nettools;
