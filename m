From: "Nahum Shalman" <nshalman@equinix.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kubevirt: init at 0.41.0
Date: Thu, 03 Jun 2021 20:44:16 +0000
Message-ID: <125561.patch.ef21d2e26ba2@nixpkgs.nixlore.dev>
In-Reply-To: <125561@nixpkgs.nixlore.dev>
References: <125561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125561/commits/ef21d2e26ba2d752a407bee1757db870b251ec78
X-GitHub-Login: nshalman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/kubevirt/default.nix | 24 +++++++++++++++++++++
 pkgs/top-level/all-packages.nix             |  2 ++
 2 files changed, 26 insertions(+)
 create mode 100644 pkgs/development/tools/kubevirt/default.nix

diff --git a/pkgs/development/tools/kubevirt/default.nix b/pkgs/development/tools/kubevirt/default.nix
new file mode 100644
index 000000000000..67e77647b4c1
--- /dev/null
+++ b/pkgs/development/tools/kubevirt/default.nix
@@ -0,0 +1,24 @@
+{ lib, buildGoModule, fetchFromGitHub }:
+
+buildGoModule rec {
+  pname = "kubevirt";
+  version = "0.41.0";
+
+  src = fetchFromGitHub {
+    owner = pname;
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "033xh8clijxj93avi6qkwfx2756ac5aqrr4hsmh1pgnp9ihxk0wx";
+  };
+
+  vendorSha256 = null;
+
+  subPackages = [ "cmd/virtctl" ];
+
+  meta = with lib; {
+    description = "A virtual machine management add-on for Kubernetes";
+    homepage = "https://github.com/kubevirt/kubevirt";
+    maintainers = with maintainers; [ nshalman ];
+    license = licenses.asl20;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 88e6731df859..3f6595bf2514 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13533,6 +13533,8 @@ in
 
   kubicorn = callPackage ../development/tools/kubicorn {  };
 
+  kubevirt = callPackage ../development/tools/kubevirt { };
+
   kubie = callPackage ../development/tools/kubie {
     inherit (darwin.apple_sdk.frameworks) Security;
   };
