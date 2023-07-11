From: "dotemup" <fireworkskid08@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] yaac: init at 1.0-beta182
Date: Tue, 11 Jul 2023 03:25:32 +0000
Message-ID: <242764.patch.fdcf01569371@nixpkgs.nixlore.dev>
In-Reply-To: <242764@nixpkgs.nixlore.dev>
References: <242764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242764/commits/fdcf01569371f3a6b5675cff518aa88d16917e88
X-GitHub-Login: dotemup
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/radio/yaac/default.nix | 48 ++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix          |  2 +
 2 files changed, 50 insertions(+)
 create mode 100644 pkgs/applications/radio/yaac/default.nix

diff --git a/pkgs/applications/radio/yaac/default.nix b/pkgs/applications/radio/yaac/default.nix
new file mode 100644
index 000000000000..0f9ab8223efa
--- /dev/null
+++ b/pkgs/applications/radio/yaac/default.nix
@@ -0,0 +1,48 @@
+{ ant, fetchsvn, jdk, jre8, lib, makeWrapper, stdenv, unzip }:
+
+stdenv.mkDerivation rec {
+
+  pname = "yaac";
+  version = "1.0-beta182";
+
+  src = fetchsvn {
+    url = "https://svn.code.sf.net/p/yetanotheraprsc/code/trunk/yaac";
+    rev = "r229";
+    sha256 = "sha256-MZxLbIawq+O8paRrLetK6voDRUZSGsIuMF+K+v57izA=";
+  };
+
+  nativeBuildInputs = [ ant jdk makeWrapper unzip ];
+
+  # TODO: Make Desktop Icon
+
+  buildPhase = ''
+    runHook preBuild
+
+    ant
+
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/bin
+    unzip /build/*/YAAC.zip -d $out
+
+    makeWrapper ${jre8}/bin/java $out/bin/yaac \
+      --add-flags "-jar $out/YAAC.jar" \
+      --set _JAVA_OPTIONS '-Dawt.useSystemAAFontSettings=on' \
+      --set _JAVA_AWT_WM_NONREPARENTING 1
+
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    description = "Yet Another APRS Client";
+    homepage = "https://www.ka2ddo.org/ka2ddo/YAAC.html";
+    license = licenses.lgpl3Plus;
+    platforms = platforms.unix;
+    maintainers = [ maintainers.dotemup ];
+  };
+
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c585a3a0eeb4..2362f6c9b3df 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -36179,6 +36179,8 @@ with pkgs;
 
   xzgv = callPackage ../applications/graphics/xzgv { };
 
+  yaac = callPackage ../applications/radio/yaac { };
+
   yabar = callPackage ../applications/window-managers/yabar { };
 
   yabar-unstable = callPackage ../applications/window-managers/yabar/unstable.nix { };
