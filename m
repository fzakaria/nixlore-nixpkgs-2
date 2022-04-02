From: "Terje Larsen" <terlar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] saw: init at 0.2.2
Date: Sat, 02 Apr 2022 19:05:50 +0000
Message-ID: <166956.patch.a04d893ab737@nixpkgs.nixlore.dev>
In-Reply-To: <166956@nixpkgs.nixlore.dev>
References: <166956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166956/commits/a04d893ab7378ba842dae4c0a46f5934e260beb6
X-GitHub-Login: terlar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/admin/saw/default.nix | 36 ++++++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix  |  2 ++
 2 files changed, 38 insertions(+)
 create mode 100644 pkgs/tools/admin/saw/default.nix

diff --git a/pkgs/tools/admin/saw/default.nix b/pkgs/tools/admin/saw/default.nix
new file mode 100644
index 000000000000..fdb1e373ea4e
--- /dev/null
+++ b/pkgs/tools/admin/saw/default.nix
@@ -0,0 +1,36 @@
+{ lib, buildGoModule, fetchFromGitHub, fetchpatch, testVersion, saw }:
+
+buildGoModule rec {
+  pname = "saw";
+  version = "0.2.2";
+
+  src = fetchFromGitHub {
+    owner = "TylerBrock";
+    repo = "saw";
+    rev = "v${version}";
+    sha256 = "n1DTUb6ZpopCWZ5ekwYI2LJQLgQwvAt3T4B2NulvxEE=";
+  };
+
+  patches = [
+    # No release has been done since project switched to go modules.
+    (fetchpatch {
+      url = "https://github.com/TylerBrock/saw/commit/0bb0a886191c3f74db88652a980bdf0891e38183.patch";
+      sha256 = "is6rgVBEGSbQq8ZYaVxLzy1N2g/9j7saVpiJCferu0M=";
+    })
+  ];
+
+  vendorSha256 = "2GTa5BEls5T1k7qQSpi6VprcTrjBmTKz7Ra5OsAJBFA=";
+
+  passthru.tests.version = testVersion {
+    package = saw;
+    command = "saw version";
+    version = "v${version}";
+  };
+
+  meta = with lib; {
+    description = "Fast, multi-purpose tool for AWS CloudWatch Logs";
+    homepage = "https://github.com/TylerBrock/saw";
+    license = licenses.mit;
+    maintainers = [ maintainers.terlar ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 016e8ff24939..3dddfcab8c4f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9792,6 +9792,8 @@ with pkgs;
 
   sasview = libsForQt5.callPackage ../applications/science/misc/sasview {};
 
+  saw = callPackage ../tools/admin/saw { };
+
   scanbd = callPackage ../tools/graphics/scanbd { };
 
   scdoc = callPackage ../tools/typesetting/scdoc { };
