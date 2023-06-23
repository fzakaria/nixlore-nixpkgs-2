From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] buildDotnetModule: add dontPublish flag
Date: Fri, 23 Jun 2023 14:28:17 +0000
Message-ID: <239382.patch.b3d889766749@nixpkgs.nixlore.dev>
In-Reply-To: <239382@nixpkgs.nixlore.dev>
References: <239382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239382/commits/b3d8897667499d41ef8e767910aa2c5b2d56a0bc
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../dotnet/build-dotnet-module/default.nix         |  1 +
 .../hooks/dotnet-install-hook.sh                   | 14 ++++++++------
 2 files changed, 9 insertions(+), 6 deletions(-)

diff --git a/pkgs/build-support/dotnet/build-dotnet-module/default.nix b/pkgs/build-support/dotnet/build-dotnet-module/default.nix
index a9c49d1e526e..87be286b025c 100644
--- a/pkgs/build-support/dotnet/build-dotnet-module/default.nix
+++ b/pkgs/build-support/dotnet/build-dotnet-module/default.nix
@@ -41,6 +41,7 @@
   # Unfortunately, dotnet has no method for doing this automatically.
   # If unset, all executables in the projects root will get installed. This may cause bloat!
 , executables ? null
+, dontPublish ? false
   # Packs a project as a `nupkg`, and installs it to `$out/share`. If set to `true`, the derivation can be used as a dependency for another dotnet project by adding it to `projectReferences`.
 , packNupkg ? false
   # The packages project file, which contains instructions on how to compile it. This can be an array of multiple project files as well.
diff --git a/pkgs/build-support/dotnet/build-dotnet-module/hooks/dotnet-install-hook.sh b/pkgs/build-support/dotnet/build-dotnet-module/hooks/dotnet-install-hook.sh
index 8035b42d0860..930103437c32 100644
--- a/pkgs/build-support/dotnet/build-dotnet-module/hooks/dotnet-install-hook.sh
+++ b/pkgs/build-support/dotnet/build-dotnet-module/hooks/dotnet-install-hook.sh
@@ -51,12 +51,14 @@ dotnetInstallHook() {
              ${dotnetFlags[@]}
     }
 
-    if (( "${#projectFile[@]}" == 0 )); then
-        dotnetPublish
-    else
-        for project in ${projectFile[@]}; do
-            dotnetPublish "$project"
-        done
+    if [[ -z "${dontPublish-}" ]]; then
+        if (( "${#projectFile[@]}" == 0 )); then
+            dotnetPublish
+        else
+            for project in ${projectFile[@]}; do
+                dotnetPublish "$project"
+            done
+        fi
     fi
 
     if [[ "${packNupkg-}" ]]; then
