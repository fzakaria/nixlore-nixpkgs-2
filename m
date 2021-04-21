From: "schnusch" <schnusch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] esbuild: init at v0.11.12
Date: Wed, 21 Apr 2021 23:25:07 +0000
Message-ID: <120121.patch.c679b92a2246@nixpkgs.nixlore.dev>
In-Reply-To: <120121@nixpkgs.nixlore.dev>
References: <120121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120121/commits/c679b92a2246bee71a2f0347a9ec8504aecdba38
X-GitHub-Login: schnusch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: SuperSandro2000 <sandro.jaeckel@posteo.de>
---
 pkgs/development/web/esbuild/default.nix | 21 +++++++++++++++++++++
 pkgs/top-level/all-packages.nix          |  2 ++
 2 files changed, 23 insertions(+)
 create mode 100644 pkgs/development/web/esbuild/default.nix

diff --git a/pkgs/development/web/esbuild/default.nix b/pkgs/development/web/esbuild/default.nix
new file mode 100644
index 000000000000..07fee7e5f248
--- /dev/null
+++ b/pkgs/development/web/esbuild/default.nix
@@ -0,0 +1,21 @@
+{ buildGoModule, fetchFromGitHub, lib }:
+
+buildGoModule rec {
+  pname = "esbuild";
+  version = "0.11.12";
+
+  src = fetchFromGitHub {
+    owner = "evanw";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "1mxj4mrq1zbvv25alnc3s36bhnnhghivgwp45a7m3cp1389ffcd1";
+  };
+
+  vendorSha256 = "1n5538yik72x94vzfq31qaqrkpxds5xys1wlibw2gn2am0z5c06q";
+
+  meta = with lib; {
+    description = "An extremely fast JavaScript bundler and minifier";
+    homepage = "https://esbuild.github.io/";
+    license = licenses.mit;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e6955ae7f891..737fee90dba8 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12766,6 +12766,8 @@ in
 
   eresi = callPackage ../development/tools/analysis/eresi { };
 
+  esbuild = callPackage ../development/web/esbuild { };
+
   evmdis = callPackage ../development/tools/analysis/evmdis { };
 
   eweb = callPackage ../development/tools/literate-programming/eweb { };
