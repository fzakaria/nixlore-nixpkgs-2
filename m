From: "Alexander Vieth" <aovieth@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] purism-ectool: style fixes
Date: Fri, 20 Aug 2021 20:52:38 +0000
Message-ID: <134999.patch.ea4302c83008@nixpkgs.nixlore.dev>
In-Reply-To: <134999@nixpkgs.nixlore.dev>
References: <134999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134999/commits/ea4302c8300841ae6a7245fb5be24203f6a9bed4
X-GitHub-Login: avieth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/purism/ectool.nix      | 28 -----------------
 .../linux/purism/ectool/default.nix           | 30 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +-
 3 files changed, 31 insertions(+), 29 deletions(-)
 delete mode 100644 pkgs/os-specific/linux/purism/ectool.nix
 create mode 100644 pkgs/os-specific/linux/purism/ectool/default.nix

diff --git a/pkgs/os-specific/linux/purism/ectool.nix b/pkgs/os-specific/linux/purism/ectool.nix
deleted file mode 100644
index 5d04942ca98f..000000000000
--- a/pkgs/os-specific/linux/purism/ectool.nix
+++ /dev/null
@@ -1,28 +0,0 @@
-{ lib, fetchgit, rustPlatform, udev, pkg-config }:
-let
-
-  gitsrc = fetchgit {
-      url = "https://source.puri.sm/firmware/librem-ec.git";
-      rev = "05d9990d7500e1cf3d09844407f77cb64c049a12";
-      sha256 = "145x8v5zmc9vp9hci0hf3lczyi1bf8hj4bawyy5vgy8bpvdsjgk7";
-    };
-
-in
-rustPlatform.buildRustPackage rec {
-  pname = "purism-ectool";
-  version = "0.3.5";
-
-  src = gitsrc + /tool;
-
-  cargoSha256 = "sha256:16ahi0qpwfk7vc2wymishg19rbyadv4sk1hp0qzsjj0m3s9ws3yh";
-
-  buildInputs = [ udev ];
-  nativeBuildInputs = [ pkg-config ];
-
-  meta = with lib; {
-    description = "The Purism EC tool";
-    homepage = "https://source.puri.sm/firmware/librem-ec";
-    license = licenses.gpl3;
-    maintainers = [maintainers.avieth];
-  };
-}
diff --git a/pkgs/os-specific/linux/purism/ectool/default.nix b/pkgs/os-specific/linux/purism/ectool/default.nix
new file mode 100644
index 000000000000..c4070abcb529
--- /dev/null
+++ b/pkgs/os-specific/linux/purism/ectool/default.nix
@@ -0,0 +1,30 @@
+{ lib, fetchFromGitLab, rustPlatform, udev, pkg-config }:
+let
+
+  gitsrc = fetchFromGitLab {
+    domain = "source.puri.sm";
+    owner = "firmware";
+    repo = "librem-ec";
+    rev = "05d9990d7500e1cf3d09844407f77cb64c049a12";
+    sha256 = "145x8v5zmc9vp9hci0hf3lczyi1bf8hj4bawyy5vgy8bpvdsjgk7";
+  };
+
+in
+rustPlatform.buildRustPackage rec {
+  pname = "purism-ectool";
+  version = "0.3.5";
+
+  src = gitsrc + /tool;
+
+  cargoSha256 = "16ahi0qpwfk7vc2wymishg19rbyadv4sk1hp0qzsjj0m3s9ws3yh";
+
+  buildInputs = [ udev ];
+  nativeBuildInputs = [ pkg-config ];
+
+  meta = with lib; {
+    description = "The Purism EC tool";
+    homepage = "https://source.puri.sm/firmware/librem-ec";
+    license = licenses.gpl3;
+    maintainers = [maintainers.avieth];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d78bc38d67ef..e92d02dbd3f2 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -326,7 +326,7 @@ with pkgs;
 
   deviceTree = callPackage ../os-specific/linux/device-tree {};
 
-  purism-ec-tool = callPackage ../os-specific/linux/purism/ectool.nix {};
+  purism-ectool = callPackage ../os-specific/linux/purism/ectool {};
 
   enum4linux = callPackage ../tools/security/enum4linux {};
 
