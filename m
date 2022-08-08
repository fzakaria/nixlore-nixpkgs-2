From: "f0x" <f0x@cthu.lu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] writefreely: refactor package to include templates and assets
Date: Mon, 08 Aug 2022 22:51:51 +0000
Message-ID: <185738.patch.d5fe6a062cb8@nixpkgs.nixlore.dev>
In-Reply-To: <185738@nixpkgs.nixlore.dev>
References: <185738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185738/commits/d5fe6a062cb8bde559bfc0efc7c42abc5ca48d4c
X-GitHub-Login: f0x52
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../applications/misc/writefreely/default.nix | 27 ++++++++++++++++++-
 1 file changed, 26 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/writefreely/default.nix b/pkgs/applications/misc/writefreely/default.nix
index 0f9631edbfaa..057e63d14495 100644
--- a/pkgs/applications/misc/writefreely/default.nix
+++ b/pkgs/applications/misc/writefreely/default.nix
@@ -1,4 +1,4 @@
-{ lib, buildGoModule, fetchFromGitHub, go-bindata }:
+{ lib, buildGoModule, fetchFromGitHub, go-bindata, lessc, nodePackages, stdenv }:
 
 buildGoModule rec {
   pname = "writefreely";
@@ -13,12 +13,37 @@ buildGoModule rec {
 
   vendorSha256 = "sha256-CBPvtc3K9hr1oEmC+yUe3kPSWx20k6eMRqoxsf3NfCE=";
 
+  writefreely-assets = stdenv.mkDerivation {
+    pname = "writefreely-assets";
+    inherit src version;
+
+    nativeBuildInputs = [ lessc ];
+
+    buildPhase = ''
+      export NODE_PATH=${nodePackages.less-plugin-clean-css}/lib/node_modules
+      (
+        cd less
+        make all
+      )
+    '';
+
+    installPhase = ''
+      mkdir $out
+      cp -r templates pages static $out/
+    '';
+  };
+
   nativeBuildInputs = [ go-bindata ];
 
   preBuild = ''
     make assets
   '';
 
+  postBuild = ''
+    mkdir $out
+    ln -s ${writefreely-assets}/templates ${writefreely-assets}/pages ${writefreely-assets}/static $out/
+  '';
+
   ldflags = [ "-s" "-w" "-X github.com/writeas/writefreely.softwareVer=${version}" ];
 
   tags = [ "sqlite" ];
