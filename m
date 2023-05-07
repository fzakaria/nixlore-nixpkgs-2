From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 025/100] gnatcoll-core: fix build on x86_64-darwin
Date: Sun, 07 May 2023 08:30:29 +0000
Message-ID: <230468.patch.0acb5e2466b2@nixpkgs.nixlore.dev>
In-Reply-To: <230468@nixpkgs.nixlore.dev>
References: <230468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230468/commits/0acb5e2466b2638aef1f27344564536b0b7435ec
X-GitHub-Login: Ninlives
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../gprbuild/gpr-project-path-hook.sh               | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/pkgs/development/tools/build-managers/gprbuild/gpr-project-path-hook.sh b/pkgs/development/tools/build-managers/gprbuild/gpr-project-path-hook.sh
index f98b2ab9e58d..bd562b925e22 100644
--- a/pkgs/development/tools/build-managers/gprbuild/gpr-project-path-hook.sh
+++ b/pkgs/development/tools/build-managers/gprbuild/gpr-project-path-hook.sh
@@ -6,3 +6,16 @@ addAdaObjectsPath() {
 }
 
 addEnvHooks "$targetOffset" addAdaObjectsPath
+
+fixDarwinRpath() {
+    for f in $(find $out -type f -executable); do
+        install_name_tool -id $f $f || true
+        for rpath in $(otool -L $f | grep rpath | awk '{print $1}'); do
+            install_name_tool -change $rpath $out/lib/$(basename $rpath) $f || true
+        done
+    done
+}
+
+if [ "$(uname)" = "Darwin" ]; then
+    preFixupPhases+=" fixDarwinRpath"
+fi
