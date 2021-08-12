From: "veleth" <llathasa@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/11] Update default.nix
Date: Thu, 12 Aug 2021 11:36:22 +0000
Message-ID: <133616.patch.61bae5655709@nixpkgs.nixlore.dev>
In-Reply-To: <133616@nixpkgs.nixlore.dev>
References: <133616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133616/commits/61bae5655709e09a13741c7fa6913bdae165a010
X-GitHub-Login: q60
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/profetch/default.nix | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/tools/misc/profetch/default.nix b/pkgs/tools/misc/profetch/default.nix
index 3ed264c38de3..d5118b346a6b 100644
--- a/pkgs/tools/misc/profetch/default.nix
+++ b/pkgs/tools/misc/profetch/default.nix
@@ -15,16 +15,16 @@ stdenv.mkDerivation rec {
 
   buildPhase = ''
     runHook preBuild
-      gplc profetch.pl --no-top-level --no-debugger    \
-                       --no-fd-lib    --no-fd-lib-warn \
-                       --min-size -o profetch
-      runHook postBuild
+    gplc profetch.pl --no-top-level --no-debugger    \
+                     --no-fd-lib    --no-fd-lib-warn \
+                     --min-size -o profetch
+    runHook postBuild
   '';
 
   installPhase = ''
-      runHook preInstall
-      install -Dm755 -t $out/bin profetch
-      runHook postInstall
+    runHook preInstall
+    install -Dm755 -t $out/bin profetch
+    runHook postInstall
   '';
 
   meta = with lib; {
