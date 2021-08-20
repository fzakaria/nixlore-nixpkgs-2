From: "Alexander Vieth" <aovieth@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] purism-ectool: init at 0.3.5
Date: Fri, 20 Aug 2021 20:52:37 +0000
Message-ID: <134999.patch.94d2e5ed61c4@nixpkgs.nixlore.dev>
In-Reply-To: <134999@nixpkgs.nixlore.dev>
References: <134999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134999/commits/94d2e5ed61c4b1398abccd5a5182bb9a39b1dcee
X-GitHub-Login: avieth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Useful tool for users of NixOS on Purism laptops.
---
 pkgs/os-specific/linux/purism/ectool.nix | 28 ++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix          |  2 ++
 2 files changed, 30 insertions(+)
 create mode 100644 pkgs/os-specific/linux/purism/ectool.nix

diff --git a/pkgs/os-specific/linux/purism/ectool.nix b/pkgs/os-specific/linux/purism/ectool.nix
new file mode 100644
index 000000000000..5d04942ca98f
--- /dev/null
+++ b/pkgs/os-specific/linux/purism/ectool.nix
@@ -0,0 +1,28 @@
+{ lib, fetchgit, rustPlatform, udev, pkg-config }:
+let
+
+  gitsrc = fetchgit {
+      url = "https://source.puri.sm/firmware/librem-ec.git";
+      rev = "05d9990d7500e1cf3d09844407f77cb64c049a12";
+      sha256 = "145x8v5zmc9vp9hci0hf3lczyi1bf8hj4bawyy5vgy8bpvdsjgk7";
+    };
+
+in
+rustPlatform.buildRustPackage rec {
+  pname = "purism-ectool";
+  version = "0.3.5";
+
+  src = gitsrc + /tool;
+
+  cargoSha256 = "sha256:16ahi0qpwfk7vc2wymishg19rbyadv4sk1hp0qzsjj0m3s9ws3yh";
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
index 16f912eb548e..d78bc38d67ef 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -326,6 +326,8 @@ with pkgs;
 
   deviceTree = callPackage ../os-specific/linux/device-tree {};
 
+  purism-ec-tool = callPackage ../os-specific/linux/purism/ectool.nix {};
+
   enum4linux = callPackage ../tools/security/enum4linux {};
 
   enum4linux-ng = python3Packages.callPackage ../tools/security/enum4linux-ng { };
