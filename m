From: "Raphael Robatsch" <raphael-git@tapesoftware.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] buildDotnetModule: Don't use the --output argument
Date: Sat, 18 Feb 2023 13:51:09 +0000
Message-ID: <216963.patch.d66d88ed2b5b@nixpkgs.nixlore.dev>
In-Reply-To: <216963@nixpkgs.nixlore.dev>
References: <216963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216963/commits/d66d88ed2b5ba5575b46b4a38363b13a2632c6c6
X-GitHub-Login: raphaelr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In SDK version 7.0.200 only, the `dotnet pack` and `dotnet publish`
commands will fail if used with a solution file (as opposed to a single
project file). This breaking change will be reverted in the next update.

Until then, specify the "PublishDir" or "PackageOutputPath" properties
directly as a workaround.

Reference: https://github.com/dotnet/sdk/issues/30624#issuecomment-1432118204
---
 .../build-dotnet-module/hooks/dotnet-install-hook.sh      | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/build-support/dotnet/build-dotnet-module/hooks/dotnet-install-hook.sh b/pkgs/build-support/dotnet/build-dotnet-module/hooks/dotnet-install-hook.sh
index 831059f941ca..603514582c57 100644
--- a/pkgs/build-support/dotnet/build-dotnet-module/hooks/dotnet-install-hook.sh
+++ b/pkgs/build-support/dotnet/build-dotnet-module/hooks/dotnet-install-hook.sh
@@ -17,11 +17,13 @@ dotnetInstallHook() {
     fi
 
     dotnetPublish() {
+        # TODO: Replace "-p:PublishDir" with "--output" when
+        # upgrading dotnet-sdk_7 to a version > 7.0.200
         local -r project="${1-}"
         env dotnet publish ${project-} \
             -p:ContinuousIntegrationBuild=true \
             -p:Deterministic=true \
-            --output "$out/lib/${pname}" \
+            -p:PublishDir="$out/lib/${pname}" \
             --configuration "@buildType@" \
             --no-build \
             ${dotnetInstallFlags[@]}  \
@@ -30,10 +32,12 @@ dotnetInstallHook() {
 
     dotnetPack() {
         local -r project="${1-}"
+        # TODO: Replace "-p:PackageOutputPath" with "--output" when
+        # upgrading dotnet-sdk_7 to a version > 7.0.200
          env dotnet pack ${project-} \
              -p:ContinuousIntegrationBuild=true \
              -p:Deterministic=true \
-             --output "$out/share" \
+             -p:PackageOutputPath="$out/share" \
              --configuration "@buildType@" \
              --no-build \
              ${dotnetPackFlags[@]}  \
