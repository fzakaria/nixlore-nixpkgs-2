From: =?utf-8?q?Sandro_Stiki=C4=87?= <sandro@stikic.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fig: init at v1.0.56 (414)
Date: Sun, 20 Mar 2022 15:47:28 +0000
Message-ID: <164990.patch.fd1517131a9a@nixpkgs.nixlore.dev>
In-Reply-To: <164990@nixpkgs.nixlore.dev>
References: <164990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164990/commits/fd1517131a9a0bf1ab32f87ba9c9f048eb3b05f1
X-GitHub-Login: opeik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/fig/default.nix | 37 ++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix        |  2 ++
 2 files changed, 39 insertions(+)
 create mode 100644 pkgs/development/tools/fig/default.nix

diff --git a/pkgs/development/tools/fig/default.nix b/pkgs/development/tools/fig/default.nix
new file mode 100644
index 000000000000..f130132e6367
--- /dev/null
+++ b/pkgs/development/tools/fig/default.nix
@@ -0,0 +1,37 @@
+{ stdenv
+, fetchurl
+, lib
+, makeWrapper
+, undmg
+, unzip
+}:
+stdenv.mkDerivation rec {
+  pname = "fig";
+  appname = "Fig";
+  binname = "fig-darwin-universal";
+  version = "1.0.56";
+  revision = "414";
+  src = fetchurl {
+    name = "fig-${version}.dmg";
+    url = "https://versions.withfig.com/fig%20${revision}.dmg";
+    sha256 = "04cfvmxk187y4b0275b9mdy2y2c1vmvx4r95g0w0gwywzvz0p0rf";
+  };
+
+  meta = with lib; {
+    description = "Adds IDE-style autocomplete to your existing terminal";
+    homepage = "https://fig.io";
+    license = licenses.unfree;
+    maintainers = with maintainers; [ opeik ];
+    platforms = platforms.darwin;
+  };
+
+  sourceRoot = "${appname}.app";
+  nativeBuildInputs = [ makeWrapper undmg unzip ];
+  installPhase = ''
+    runHook preInstall
+    mkdir -p $out/{Applications/${appname}.app,bin}
+    cp -R . $out/Applications/${appname}.app
+    makeWrapper $out/Applications/${appname}.app/Contents/MacOS/${binname} $out/bin/${pname}
+    runHook postInstall
+  '';
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index dc128b10112e..5625d654f97f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5481,6 +5481,8 @@ with pkgs;
 
   fierce = callPackage ../tools/security/fierce { };
 
+  fig = callPackage ../development/tools/fig { };
+
   figlet = callPackage ../tools/misc/figlet { };
 
   file = callPackage ../tools/misc/file {
