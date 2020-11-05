From: "Bart Brouns" <bart@magnetophon.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] android-image-utils: init at 2012-08-08
Date: Thu, 05 Nov 2020 19:48:15 +0000
Message-ID: <102959.patch.51ebd6183e0d@nixpkgs.nixlore.dev>
In-Reply-To: <102959@nixpkgs.nixlore.dev>
References: <102959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102959/commits/51ebd6183e0d88e5574fd7fdabced243e5508ea5
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../mobile/android-image-utils/default.nix    | 26 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 28 insertions(+)
 create mode 100644 pkgs/development/mobile/android-image-utils/default.nix

diff --git a/pkgs/development/mobile/android-image-utils/default.nix b/pkgs/development/mobile/android-image-utils/default.nix
new file mode 100644
index 000000000000..ad1ba84cf7c5
--- /dev/null
+++ b/pkgs/development/mobile/android-image-utils/default.nix
@@ -0,0 +1,26 @@
+{ stdenv, fetchFromGitHub, autoreconfHook, zlib }:
+
+stdenv.mkDerivation rec {
+  pname = "android-image-utils";
+  version = "2012-08-08";
+
+  src = fetchFromGitHub {
+    owner = "freesmartphone";
+    repo = "utilities";
+    rev = "1097722a3e5c92e6bef32c1c5eb75f199411c944";
+    sha256 = "16qwiazik6yqnp2bdrmg603ddz62xk75xqjn5272c4mw5f7kv2q1";
+  };
+
+  nativeBuildInputs = [ autoreconfHook ];
+  buildInputs = [ zlib ];
+
+  sourceRoot = "source/android/image-utils";
+
+  meta = with stdenv.lib; {
+    description = "extract parts from Android boot.img images";
+    inherit (src.meta) homepage;
+    license = licenses.bsd3;
+    maintainers = with maintainers; [ magnetophon ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e229b8b8e6d4..8e08c790e6c8 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1315,6 +1315,8 @@ in
 
   anbox = callPackage ../os-specific/linux/anbox { };
 
+  android-image-utils = callPackage ../development/mobile/android-image-utils { };
+
   androidenv = callPackage ../development/mobile/androidenv {
     pkgs_i686 = pkgsi686Linux;
   };
