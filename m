From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] marksman: init at 2022-07-31
Date: Thu, 04 Aug 2022 06:40:14 +0000
Message-ID: <185100.patch.d73814e3d8d2@nixpkgs.nixlore.dev>
In-Reply-To: <185100@nixpkgs.nixlore.dev>
References: <185100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185100/commits/d73814e3d8d27a7e12d93662beae4d52ce1dfd40
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/marksman/default.nix | 42 +++++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix   |  2 ++
 2 files changed, 44 insertions(+)
 create mode 100644 pkgs/servers/marksman/default.nix

diff --git a/pkgs/servers/marksman/default.nix b/pkgs/servers/marksman/default.nix
new file mode 100644
index 000000000000..964579130152
--- /dev/null
+++ b/pkgs/servers/marksman/default.nix
@@ -0,0 +1,42 @@
+{ stdenv
+, lib
+, fetchurl
+, autoPatchelfHook
+, zlib
+}:
+
+stdenv.mkDerivation rec {
+  pname = "marksman";
+  version = "2022-07-31";
+
+  src = fetchurl {
+    url = "https://github.com/artempyanykh/marksman/releases/download/2022-07-31/marksman-linux";
+    sha256 = "sha256-f7p6cRDnJ+0Bvq6ACdXDZt4rVmFVLSHVITmU5/ChUYA=";
+  };
+
+  nativeBuildInputs = [
+    autoPatchelfHook
+    makeWrapper
+  ];
+
+  buildInputs = [
+    stdenv.cc.cc.lib
+    zlib
+  ];
+
+  dontUnpack = true;
+  dontBuild = true;
+  dontStrip = true;
+
+  installPhase = ''
+    install -Dm755 ${src} $out/bin/marksman
+  '';
+
+  meta = with lib; {
+    description = "Markdown LSP server providing completion, cross-references, diagnostics, and more";
+    homepage = "https://github.com/artempyanykh/marksman";
+    license = licenses.mit;
+    platforms = [ "x86_64-linux" ];
+    maintainers = with maintainers; [ onny ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 74576c8f7b8e..aa16f16a0340 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -22519,6 +22519,8 @@ with pkgs;
 
   maker-panel = callPackage ../tools/misc/maker-panel { };
 
+  marksman = callPackage ../servers/marksman { };
+
   mastodon = callPackage ../servers/mastodon { };
 
   materialize = callPackage ../servers/sql/materialize {
