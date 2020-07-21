From: "Jaka Hudoklin" <jaka@x-truder.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] okteto: init at 1.8.15
Date: Tue, 21 Jul 2020 08:21:32 +0000
Message-ID: <93583.patch.26c7046f06a1@nixpkgs.nixlore.dev>
In-Reply-To: <93583@nixpkgs.nixlore.dev>
References: <93583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93583/commits/26c7046f06a137d8461fc169cea456b8def3d9d0
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/okteto/default.nix | 30 +++++++++++++++++++++++
 pkgs/top-level/all-packages.nix           |  2 ++
 2 files changed, 32 insertions(+)
 create mode 100644 pkgs/development/tools/okteto/default.nix

diff --git a/pkgs/development/tools/okteto/default.nix b/pkgs/development/tools/okteto/default.nix
new file mode 100644
index 000000000000..f179d3c32898
--- /dev/null
+++ b/pkgs/development/tools/okteto/default.nix
@@ -0,0 +1,30 @@
+{ lib, buildGoModule, fetchFromGitHub, installShellFiles }:
+
+buildGoModule rec {
+  pname = "okteteo";
+  version = "1.8.15";
+
+  goPackagePath = "github.com/okteto/okteto";
+  subPackages = ["."];
+
+  buildFlagsArray = [
+    "-tags=osusergo netgo"
+    "-ldflags=-s -w -X ${goPackagePath}/pkg/config.VersionString=${version}"
+  ];
+
+  src = fetchFromGitHub {
+    owner = "okteto";
+    repo = "okteto";
+    rev = version;
+    sha256 = "0eFo0gYciLoHIebMRMqrOMMclG23D9mRoxCQIffvSP0=";
+  };
+
+  vendorSha256 = "5F/SXs5jqLfZXqXPO93KCfDneDcCZNzjhYJ4jqzkfuw=";
+
+  meta = with lib; {
+    description = "Build better applications by developing and testing your code directly in Kubernetes.";
+    homepage = "https://github.com/okteto/okteto";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ offline ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 0c3a450031fa..b91b19de1c5e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -14151,6 +14151,8 @@ in
 
   ogrepaged = callPackage ../development/libraries/ogrepaged { };
 
+  okteto = callPackage ../development/tools/okteto { };
+
   olm = callPackage ../development/libraries/olm { };
 
   one_gadget = callPackage ../development/tools/misc/one_gadget { };
