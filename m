From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] dotnetCorePackages.fetchNupkg: add Wayland libs to Avalonia.Wayland
Date: Sat, 12 Dec 2026 20:34:36 +0000
Message-ID: <601531.patch.6142b52ca8c3@nixpkgs.nixlore.dev>
In-Reply-To: <601531@nixpkgs.nixlore.dev>
References: <601531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601531/commits/6142b52ca8c38561292ae6cd12099adfa7be6ba6
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../dotnet/fetch-nupkg/overrides.nix            | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/pkgs/build-support/dotnet/fetch-nupkg/overrides.nix b/pkgs/build-support/dotnet/fetch-nupkg/overrides.nix
index 91b78b9f0e6d..2ddc0b7c947b 100644
--- a/pkgs/build-support/dotnet/fetch-nupkg/overrides.nix
+++ b/pkgs/build-support/dotnet/fetch-nupkg/overrides.nix
@@ -3,6 +3,7 @@
   dotnetCorePackages,
   fontconfig,
   lib,
+  libGL,
   libice,
   libsm,
   libx11,
@@ -10,8 +11,10 @@
   libxext,
   libxfixes,
   libxi,
+  libxkbcommon,
   libxrandr,
   stdenv,
+  wayland,
   writeText,
   allowSdkPackages ? false,
 }:
@@ -74,6 +77,20 @@
       }
     );
 
+  "Avalonia.Wayland" =
+    package:
+    package.overrideAttrs (
+      old:
+      lib.optionalAttrs (!stdenv.hostPlatform.isDarwin) {
+        setupHook = writeText "setupHook.sh" ''
+          prependToVar dotnetRuntimeDeps \
+            "${lib.getLib libGL}" \
+            "${lib.getLib libxkbcommon}" \
+            "${lib.getLib wayland}"
+        '';
+      }
+    );
+
   "Avalonia.BuildServices" =
     package:
     package.overrideAttrs (old: {
