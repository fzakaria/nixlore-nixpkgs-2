From: "Samuel Dionne-Riel" <samuel@dionne-riel.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] bootlogd: Init at 2.95.2
Date: Fri, 14 May 2021 21:12:49 +0000
Message-ID: <123039.patch.da4329c428b6@nixpkgs.nixlore.dev>
In-Reply-To: <123039@nixpkgs.nixlore.dev>
References: <123039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123039/commits/da4329c428b611de523009478031aa479c31c68b
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/system/bootlogd/default.nix | 27 ++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix        |  2 ++
 2 files changed, 29 insertions(+)
 create mode 100644 pkgs/tools/system/bootlogd/default.nix

diff --git a/pkgs/tools/system/bootlogd/default.nix b/pkgs/tools/system/bootlogd/default.nix
new file mode 100644
index 000000000000..83e849996ccb
--- /dev/null
+++ b/pkgs/tools/system/bootlogd/default.nix
@@ -0,0 +1,27 @@
+{ stdenv, lib, fetchFromGitHub }:
+
+stdenv.mkDerivation rec {
+  pname = "bootlogd";
+  version = "2.95.2";
+
+  src = fetchFromGitHub {
+    owner = "mobile-nixos";
+    repo = "bootlogd";
+    rev = "v${version}";
+    sha256 = "1i8ypigwvqd0scba4r6c1a5pavb5w0jcz73gicm51lyfz5f9rqp9";
+  };
+
+  sourceRoot = "source/src";
+
+  makeFlags = [
+    "PREFIX=${placeholder "out"}"
+  ];
+
+  meta = with lib; {
+    license = licenses.gpl2Plus;
+    description = "Early logs multiplexer";
+    homepage = "https://github.com/mobile-nixos/bootlogd";
+    maintainers = [ maintainers.samueldr ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 67d5cd2f4754..0f2427519e25 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -19751,6 +19751,8 @@ in
 
   bolt = callPackage ../os-specific/linux/bolt { };
 
+  bootlogd = callPackage ../tools/system/bootlogd { };
+
   bridge-utils = callPackage ../os-specific/linux/bridge-utils { };
 
   busybox = callPackage ../os-specific/linux/busybox { };
