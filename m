From: =?utf-8?q?=E5=B1=B1=E4=B8=8B?= <hello@yamashit.ax>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] basecamp: init at 2.3.8
Date: Sat, 08 Apr 2023 04:03:37 +0000
Message-ID: <225256.patch.af7cecd655f5@nixpkgs.nixlore.dev>
In-Reply-To: <225256@nixpkgs.nixlore.dev>
References: <225256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225256/commits/af7cecd655f54b1a24d45c0b7395d4cb729815b9
X-GitHub-Login: yamashitax
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/basecamp/default.nix | 42 +++++++++++++++++++++
 pkgs/top-level/all-packages.nix             |  2 +
 2 files changed, 44 insertions(+)
 create mode 100644 pkgs/applications/misc/basecamp/default.nix

diff --git a/pkgs/applications/misc/basecamp/default.nix b/pkgs/applications/misc/basecamp/default.nix
new file mode 100644
index 000000000000..5faa5c5b2bac
--- /dev/null
+++ b/pkgs/applications/misc/basecamp/default.nix
@@ -0,0 +1,42 @@
+{ lib
+, fetchurl
+, undmg
+, stdenv
+}:
+
+stdenv.mkDerivation rec {
+  pname = "basecamp";
+  version = "2.3.8";
+  src =
+    let
+      base = "https://bc3-desktop.s3.amazonaws.com";
+    in
+      {
+        aarch64-darwin = fetchurl {
+          url = "${base}/mac_arm64/basecamp3_arm64.dmg";
+          sha256 = "sha256-LESKioh4XpCTEo2LlWb2nIEWbMKkmx5beRSgE2I04dk=";
+        };
+        x86_64-darwin = fetchurl {
+          url = "${base}/mac/basecamp3.dmg";
+          sha256 = "sha256-Ay+fHHrvTtqEZI2eRpQWitn77noIzDuVMRgezNM9WEY=";
+        };
+      }.${stdenv.hostPlatform.system} or (throw "Unsupported system: ${stdenv.hostPlatform.system}");
+
+  sourceRoot = "Basecamp 3.app";
+
+  nativeBuildInputs = [ undmg ];
+
+  installPhase = ''
+    mkdir -p "$out/Applications/Basecamp 3.app"
+    cp -R . "$out/Applications/Basecamp 3.app"
+    mkdir "$out/bin"
+    ln -s "$out/Applications/Basecamp 3.app/Contents/MacOS/Basecamp 3" "$out/bin/basecamp"
+  '';
+
+  meta = with lib; {
+    description = "Refreshingly simple project management";
+    homepage = "https://basecamp.com";
+    license = licenses.unfree;
+    maintainers = with maintainers; [ yamashitax ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1f0487330181..5133f098b36d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -38133,6 +38133,8 @@ with pkgs;
 
   avell-unofficial-control-center = python3Packages.callPackage ../applications/misc/avell-unofficial-control-center { };
 
+  basecamp = callPackage ../applications/misc/basecamp { };
+
   beep = callPackage ../misc/beep { };
 
   bees = callPackage ../tools/filesystems/bees { };
