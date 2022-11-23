From: "Scott Trinh" <scottyparade@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pulumiPackages.pulumi-language-nodejs: init at 3.47.0
Date: Wed, 23 Nov 2022 02:45:51 +0000
Message-ID: <202462.patch.a0465b3531e7@nixpkgs.nixlore.dev>
In-Reply-To: <202462@nixpkgs.nixlore.dev>
References: <202462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202462/commits/a0465b3531e7b9278f5937175aa14e9617c81a74
X-GitHub-Login: scotttrinh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/admin/pulumi-packages/default.nix  |  1 +
 .../pulumi-language-nodejs.nix                | 33 +++++++++++++++++++
 2 files changed, 34 insertions(+)
 create mode 100644 pkgs/tools/admin/pulumi-packages/pulumi-language-nodejs.nix

diff --git a/pkgs/tools/admin/pulumi-packages/default.nix b/pkgs/tools/admin/pulumi-packages/default.nix
index f343f9c893ba..caf9ce9c581a 100644
--- a/pkgs/tools/admin/pulumi-packages/default.nix
+++ b/pkgs/tools/admin/pulumi-packages/default.nix
@@ -7,5 +7,6 @@ in
   pulumi-aws-native = callPackage' ./pulumi-aws-native.nix { };
   pulumi-azure-native = callPackage' ./pulumi-azure-native.nix { };
   pulumi-language-python = callPackage ./pulumi-language-python.nix { };
+  pulumi-language-nodejs = callPackage ./pulumi-language-nodejs.nix { };
   pulumi-random = callPackage' ./pulumi-random.nix { };
 }
diff --git a/pkgs/tools/admin/pulumi-packages/pulumi-language-nodejs.nix b/pkgs/tools/admin/pulumi-packages/pulumi-language-nodejs.nix
new file mode 100644
index 000000000000..828483c22859
--- /dev/null
+++ b/pkgs/tools/admin/pulumi-packages/pulumi-language-nodejs.nix
@@ -0,0 +1,33 @@
+{ lib
+, buildGoModule
+, pulumi
+, nodejs
+}:
+buildGoModule rec {
+  inherit (pulumi) version src;
+
+  pname = "pulumi-language-nodejs";
+
+  sourceRoot = "${src.name}/sdk";
+
+  vendorHash = "sha256-IZIdLmNGMFjRdkLPoE9UyON3pX/GBIgz/rv108v8iLY=";
+
+  subPackages = [
+    "nodejs/cmd/pulumi-language-nodejs"
+  ];
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X github.com/pulumi/pulumi/sdk/v3/go/common/version.Version=${version}"
+  ];
+
+  checkInputs = [
+    nodejs
+  ];
+
+  postInstall = ''
+    cp nodejs/dist/pulumi-resource-pulumi-nodejs $out/bin
+    cp nodejs/dist/pulumi-analyzer-policy $out/bin
+  '';
+}
