From: "polykernel" <81340136+polykernel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fnott: use fetchFromGitea instead of fetchgit
Date: Sat, 07 Aug 2021 14:58:40 +0000
Message-ID: <133022.patch.14266db9f2e3@nixpkgs.nixlore.dev>
In-Reply-To: <133022@nixpkgs.nixlore.dev>
References: <133022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133022/commits/14266db9f2e36a3c0ad7e55236048fe5bd8b7451
X-GitHub-Login: polykernel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/fnott/default.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/misc/fnott/default.nix b/pkgs/applications/misc/fnott/default.nix
index 8610f5411960..4c2e262c9ae1 100644
--- a/pkgs/applications/misc/fnott/default.nix
+++ b/pkgs/applications/misc/fnott/default.nix
@@ -1,6 +1,6 @@
 { stdenv
 , lib
-, fetchgit
+, fetchFromGitea
 , pkg-config
 , meson
 , ninja
@@ -21,10 +21,12 @@ stdenv.mkDerivation rec {
   pname = "fnott";
   version = "1.1.0";
 
-  src = fetchgit {
-    url = "https://codeberg.org/dnkl/fnott.git";
+  src = fetchFromGitea {
+    domain = "codeberg.org";
+    owner = "dnkl";
+    repo = "fnott";
     rev = version;
-    sha256 = "sha256-lePd36TFQKZd+B7puUbQhLVrbybeSPjMTFWfY0B82S4=";
+    sha256 = "sha256-gzU5AqjCIZlhLbnj/xuSGJ69ZhLv9zQxlM0Nn+MIX/U=";
   };
 
   nativeBuildInputs = [
