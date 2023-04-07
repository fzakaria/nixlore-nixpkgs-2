From: =?utf-8?q?=E5=B1=B1=E4=B8=8B?= <hello@yamashit.ax>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] gitx: init at 0.23
Date: Fri, 07 Apr 2023 08:26:34 +0000
Message-ID: <225130.patch.bd50ca96fe72@nixpkgs.nixlore.dev>
In-Reply-To: <225130@nixpkgs.nixlore.dev>
References: <225130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225130/commits/bd50ca96fe72265d7db36c5a45c1cc361c85bcbb
X-GitHub-Login: yamashitax
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/darwin/gitx-bin/default.nix | 48 ++++++++++++++++++++
 pkgs/top-level/all-packages.nix              |  2 +
 2 files changed, 50 insertions(+)
 create mode 100644 pkgs/os-specific/darwin/gitx-bin/default.nix

diff --git a/pkgs/os-specific/darwin/gitx-bin/default.nix b/pkgs/os-specific/darwin/gitx-bin/default.nix
new file mode 100644
index 000000000000..d7886ec3f613
--- /dev/null
+++ b/pkgs/os-specific/darwin/gitx-bin/default.nix
@@ -0,0 +1,48 @@
+{ lib
+, fetchurl
+, undmg
+, stdenv
+, metaCommon ? { }
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "gitx-bin";
+  version = "1.0";
+  src =
+    let
+      base = "https://github.com/gitx/gitx/releases/download";
+    in
+      {
+        aarch64-darwin = fetchurl {
+          url = "${base}/${finalAttrs.version}/GitX-arm64.dmg";
+          hash = "sha256-azUK3104gm2DSiXgzayz87w4Zwy9kopZvXmCsdUo6g8=";
+        };
+        x86_64-darwin = fetchurl {
+          url = "${base}/${finalAttrs.version}/GitX-x86_64.dmg";
+          hash = "sha256-ul7cgsJg+99LbnTC46RVsnDr3m1clKkUDyEr7ByrlQc=";
+        };
+      }.${stdenv.hostPlatform.system} or (throw "Unsupported system: ${stdenv.hostPlatform.system}");
+
+  sourceRoot = "GitX.app";
+
+  nativeBuildInputs = [ undmg ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p "$out/Applications/GitX.app"
+    cp -R . "$out/Applications/GitX.app"
+    mkdir "$out/bin"
+    ln -s "$out/Applications/GitX.app/Contents/MacOS/GitX" "$out/bin/$pname"
+
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    description = "The best fork of the best lightweight, visual git client for macOS.";
+    homepage = "https://gitx.github.io";
+    license = licenses.gpl2;
+    maintainers = with maintainers; [ yamashitax ];
+    platforms = platforms.darwin;
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f996c0c00e13..5c3946b8290b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3770,6 +3770,8 @@ with pkgs;
 
   oracle-instantclient = callPackage ../development/libraries/oracle-instantclient { };
 
+  gitx-bin = callPackage ../os-specific/darwin/gitx-bin { };
+
   goku = callPackage ../os-specific/darwin/goku { };
 
   grandperspective = callPackage ../os-specific/darwin/grandperspective { };
