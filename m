From: "pcasaretto" <pcasaretto@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] add a first draft for numary/ledger package
Date: Tue, 13 Sep 2022 19:31:05 +0000
Message-ID: <191106.patch.d8e69d941216@nixpkgs.nixlore.dev>
In-Reply-To: <191106@nixpkgs.nixlore.dev>
References: <191106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191106/commits/d8e69d9412164531d29e7b13d21fe6fa9923e544
X-GitHub-Login: pcasaretto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/numary/default.nix | 28 ++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix    |  2 ++
 2 files changed, 30 insertions(+)
 create mode 100644 pkgs/tools/misc/numary/default.nix

diff --git a/pkgs/tools/misc/numary/default.nix b/pkgs/tools/misc/numary/default.nix
new file mode 100644
index 000000000000..789f96edacfe
--- /dev/null
+++ b/pkgs/tools/misc/numary/default.nix
@@ -0,0 +1,28 @@
+{ buildGoModule, fetchFromGitHub, lib, numary, testers }:
+
+buildGoModule rec {
+  pname = "numary";
+  version = "1.7.4";
+
+  src = fetchFromGitHub {
+    owner = "numary";
+    repo = "ledger";
+    rev = "v${version}";
+    hash = "sha256-fNV5a70Kno+6TozjcGRygxdJmrFepe+s8wIbbzO5q4k=";
+  };
+
+  vendorSha256 = "sha256-P4/wq2Sn6xEcIzYUFf6Vus1wrBBGKumTYFRoCEfkvrQ=";
+
+  passthru.tests.version = testers.testVersion {
+    package = numary;
+    command = "numary version";
+  };
+
+  checkPhase = "";
+
+  meta = with lib; {
+    description = "A programmable financial ledger to build money-moving apps";
+    homepage = "https://www.formance.com/";
+    license = licenses.mit;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 57899333238b..b64754f404cb 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -394,6 +394,8 @@ with pkgs;
 
   colorz = callPackage ../tools/misc/colorz { };
 
+  numary = callPackage ../tools/misc/numary { };
+
   colorpanes = callPackage ../tools/misc/colorpanes { };
 
   colorpicker = callPackage ../tools/misc/colorpicker { };
