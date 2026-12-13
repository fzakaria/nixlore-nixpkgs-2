From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vinegar: run go test in checkPhase
Date: Sun, 13 Dec 2026 05:36:29 +0000
Message-ID: <601701.patch.df4634e3fbae@nixpkgs.nixlore.dev>
In-Reply-To: <601701@nixpkgs.nixlore.dev>
References: <601701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601701/commits/df4634e3fbae4460acc5e2c2b2f10acc6bd04255
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vi/vinegar/package.nix | 18 +++++++-----------
 1 file changed, 7 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/vi/vinegar/package.nix b/pkgs/by-name/vi/vinegar/package.nix
index 1a892a2ec30e..cbb7af786f48 100644
--- a/pkgs/by-name/vi/vinegar/package.nix
+++ b/pkgs/by-name/vi/vinegar/package.nix
@@ -138,17 +138,13 @@ buildGoModule (finalAttrs: {
     runHook postBuild
   '';
 
-  # Add getGoDirs to checkPhase since it is not being provided by the buildPhase
-  preCheck = ''
-    getGoDirs() {
-      local type;
-      type="$1"
-      if [ -n "$subPackages" ]; then
-        echo "$subPackages" | sed "s,\(^\| \),\1./,g"
-      else
-        find . -type f -name \*$type.go -exec dirname {} \; | grep -v "/vendor/" | sort --unique | grep -v "$exclude"
-      fi
-    }
+  # The default checkPhase needs getGoDirs and $exclude, which only the default buildPhase defines
+  checkPhase = ''
+    runHook preCheck
+
+    GOFLAGS=''${GOFLAGS//-trimpath/} go test ./...
+
+    runHook postCheck
   '';
 
   installPhase = ''
