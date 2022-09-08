From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/13] build-dotnet-module: strip --runtime flags without using rid
Date: Thu, 08 Sep 2022 13:05:42 +0000
Message-ID: <190330.patch.32c84bcca84a@nixpkgs.nixlore.dev>
In-Reply-To: <190330@nixpkgs.nixlore.dev>
References: <190330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190330/commits/32c84bcca84af3b52fde12a5c1cc83131bd6e710
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/dotnet/build-dotnet-module/default.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/build-support/dotnet/build-dotnet-module/default.nix b/pkgs/build-support/dotnet/build-dotnet-module/default.nix
index bf20d0138778..c5e65945755f 100644
--- a/pkgs/build-support/dotnet/build-dotnet-module/default.nix
+++ b/pkgs/build-support/dotnet/build-dotnet-module/default.nix
@@ -161,10 +161,9 @@ stdenvNoCC.mkDerivation (args // {
         # That causes conflicts. To circumvent it we remove all occurances of the flag.
         flags =
           let
-            hasRid = flag: lib.any (v: v) (map (rid: lib.hasInfix rid flag) (lib.attrValues dotnet-sdk.runtimeIdentifierMap));
+            isRuntime = flag: lib.hasPrefix "--runtime" flag;
           in
-          builtins.filter (flag: !(hasRid flag)) (dotnetFlags ++ dotnetRestoreFlags);
-
+            builtins.filter (flag: !(isRuntime flag)) (dotnetFlags ++ dotnetRestoreFlags);
         runtimeIds = map (system: dotnetCorePackages.systemToDotnetRid system) platforms;
       in
       writeShellScript "fetch-${pname}-deps" ''
