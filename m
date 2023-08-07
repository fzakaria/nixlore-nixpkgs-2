From: "klchen0112" <klchen0112@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] tidgi: init at 0.8.0
Date: Mon, 07 Aug 2023 10:25:21 +0000
Message-ID: <247712.patch.73ed65e61f0d@nixpkgs.nixlore.dev>
In-Reply-To: <247712@nixpkgs.nixlore.dev>
References: <247712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247712/commits/73ed65e61f0dcc6a92ea682f33ba0b361fc3d650
X-GitHub-Login: klchen0112
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/tidgi/default.nix | 49 ++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix          |  2 +
 2 files changed, 51 insertions(+)
 create mode 100644 pkgs/applications/misc/tidgi/default.nix

diff --git a/pkgs/applications/misc/tidgi/default.nix b/pkgs/applications/misc/tidgi/default.nix
new file mode 100644
index 000000000000..e951dc696018
--- /dev/null
+++ b/pkgs/applications/misc/tidgi/default.nix
@@ -0,0 +1,49 @@
+{ lib
+, stdenvNoCC
+, fetchurl
+, unzip
+}:
+
+stdenvNoCC.mkDerivation rec {
+  pname = "tidgi";
+  version = "0.8.0";
+
+  src =
+    if stdenvNoCC.isAarch64 then
+      (fetchurl
+        {
+          url = "https://github.com/tiddly-gittly/TidGi-Desktop/releases/download/v${version}/TidGi-darwin-arm64-${version}.zip";
+          hash = "sha256-e3ChSHljZSJiPh6KJ66BgAurBID/HiUQ7Gefq6mpU+c=";
+        })
+    else
+      (
+        fetchurl
+          {
+            url = "https://github.com/tiddly-gittly/TidGi-Desktop/releases/download/v${version}/TidGi-darwin-x64-${version}.zip";
+            sha256 = "sha256-w3oNaiaThsjX8kBCUEgBMRVb+R57bH7zABM2K3bdUeU=";
+          });
+
+  dontPatch = true;
+  dontConfigure = true;
+  dontBuild = true;
+  dontFixup = true;
+
+  nativeBuildInputs = [ unzip ];
+
+  sourceRoot = ".";
+
+  installPhase = ''
+    mkdir -p $out/Applications
+    cp -r *.app $out/Applications
+  '';
+
+
+  meta = with lib; {
+    description = "Customizable personal knowledge-base with git as backup manager and blogging platform.";
+    homepage = "https://github.com/tiddly-gittly/TidGi-Desktop";
+    changelog = "https://github.com/tiddly-gittly/TidGi-Desktop/releases/tag/${version}";
+    license = licenses.mpl20;
+    maintainers = with maintainers; [ klchen0112 ];
+    platforms = [ "aarch64-darwin" "x64-darwin" ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d337d9f574da..b3f5b86e9edc 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -41678,4 +41678,6 @@ with pkgs;
   gitrs = callPackage ../tools/misc/gitrs { };
 
   wttrbar = callPackage ../applications/misc/wttrbar { };
+
+  tidgi = callPackage ../applications/misc/tidgi { };
 }
