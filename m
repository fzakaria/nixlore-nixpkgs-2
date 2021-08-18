From: "David Barroso" <dbarrosop@dravetech.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] pulumi-bin: added support for darwin-aarch64
Date: Wed, 18 Aug 2021 08:46:24 +0000
Message-ID: <134624.patch.bc8c265f2b22@nixpkgs.nixlore.dev>
In-Reply-To: <134624@nixpkgs.nixlore.dev>
References: <134624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134624/commits/bc8c265f2b22e93be5a3f8cb3effe9b885e08564
X-GitHub-Login: dbarrosop
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/admin/pulumi/update.sh | 17 +++++++++++------
 1 file changed, 11 insertions(+), 6 deletions(-)

diff --git a/pkgs/tools/admin/pulumi/update.sh b/pkgs/tools/admin/pulumi/update.sh
index b65ea5e34968..48fc88228685 100755
--- a/pkgs/tools/admin/pulumi/update.sh
+++ b/pkgs/tools/admin/pulumi/update.sh
@@ -33,7 +33,7 @@ plugins=(
 )
 
 function genMainSrc() {
-    local url="https://get.pulumi.com/releases/sdk/pulumi-v${VERSION}-$1-x64.tar.gz"
+    local url="https://get.pulumi.com/releases/sdk/pulumi-v${VERSION}-$1.tar.gz"
     local sha256
     sha256=$(nix-prefetch-url "$url")
     echo "      {"
@@ -48,7 +48,7 @@ function genSrcs() {
         local version=${plugVers#*=}
         # url as defined here
         # https://github.com/pulumi/pulumi/blob/06d4dde8898b2a0de2c3c7ff8e45f97495b89d82/pkg/workspace/plugins.go#L197
-        local url="https://api.pulumi.com/releases/plugins/pulumi-resource-${plug}-v${version}-$1-amd64.tar.gz"
+        local url="https://api.pulumi.com/releases/plugins/pulumi-resource-${plug}-${version}-$1.tar.gz"
         local sha256
         sha256=$(nix-prefetch-url "$url")
         echo "      {"
@@ -67,13 +67,18 @@ function genSrcs() {
   pulumiPkgs = {
     x86_64-linux = [
 EOF
-  genMainSrc "linux"
-  genSrcs "linux"
+  genMainSrc "linux-x64"
+  genSrcs "linux-amd64"
   echo "    ];"
   echo "    x86_64-darwin = ["
 
-  genMainSrc "darwin"
-  genSrcs "darwin"
+  genMainSrc "darwin-x64"
+  genSrcs "darwin-amd64"
+  echo "    ];"
+  echo "    aarch64-darwin = ["
+
+  genMainSrc "darwin-arm64"
+  genSrcs "darwin-arm64"
   echo "    ];"
   echo "  };"
   echo "}"
