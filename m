From: "Richard Scharf" <72913455+RichardScharf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] madness-interactive-reloaded: fix vet and eval checks
Date: Sat, 12 Dec 2026 19:03:24 +0000
Message-ID: <601481.patch.b56590d3074f@nixpkgs.nixlore.dev>
In-Reply-To: <601481@nixpkgs.nixlore.dev>
References: <601481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601481/commits/b56590d3074fc36a4e1d1944d15f3c41fa471376
X-GitHub-Login: RichardScharf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261212190324.rTQPDH1s4HNpujmkpgK8YcdK6_Wchwyi3wfzCidfeTg@z>

Assisted-by: Gemini (Neon, High)
---
 .../ma/madness-interactive-reloaded/deps.json | 30 -------------------
 .../madness-interactive-reloaded/package.nix  | 12 ++++++--
 2 files changed, 9 insertions(+), 33 deletions(-)

diff --git a/pkgs/by-name/ma/madness-interactive-reloaded/deps.json b/pkgs/by-name/ma/madness-interactive-reloaded/deps.json
index 9e492af40557..e3e21c281039 100644
--- a/pkgs/by-name/ma/madness-interactive-reloaded/deps.json
+++ b/pkgs/by-name/ma/madness-interactive-reloaded/deps.json
@@ -9,16 +9,6 @@
     "version": "2.3.5",
     "hash": "sha256-HWacddaeYE3t+ii/DixUauNeCUUham44d0ZtH3/P4FA="
   },
-  {
-    "pname": "Microsoft.AspNetCore.App.Ref",
-    "version": "8.0.33",
-    "hash": "sha256-eC4NCkKUEA2AaRlfi447UrGstFKy85zx3j17NMTdcHw="
-  },
-  {
-    "pname": "Microsoft.AspNetCore.App.Runtime.linux-x64",
-    "version": "8.0.33",
-    "hash": "sha256-6Fyns6E4os6WmK6gcogQl7L8SEvnK86gNDwtmbGUZKI="
-  },
   {
     "pname": "Microsoft.CodeAnalysis.Analyzers",
     "version": "3.3.4",
@@ -114,26 +104,6 @@
     "version": "9.0.0",
     "hash": "sha256-ZNLusK1CRuq5BZYZMDqaz04PIKScE2Z7sS2tehU7EJs="
   },
-  {
-    "pname": "Microsoft.NET.ILLink.Tasks",
-    "version": "8.0.33",
-    "hash": "sha256-Pw5sZAESO7+F9x6Onb0KX753C4dm3at4Uz9on30n2Qw="
-  },
-  {
-    "pname": "Microsoft.NETCore.App.Host.linux-x64",
-    "version": "8.0.33",
-    "hash": "sha256-RIRrs9NI/sIj7Rce9zOhn7ZDcGLi4uZLvDwd6szv7h4="
-  },
-  {
-    "pname": "Microsoft.NETCore.App.Ref",
-    "version": "8.0.33",
-    "hash": "sha256-FU1+KthdcxBhoVP23AsUofPQXeB5BUdXH2q/PFVuZC4="
-  },
-  {
-    "pname": "Microsoft.NETCore.App.Runtime.linux-x64",
-    "version": "8.0.33",
-    "hash": "sha256-2xa/T/ah2Q3ROUs52/lyON6LEBYwH2y1dJETJPOFF0A="
-  },
   {
     "pname": "NativeFileDialogExtendedSharp",
     "version": "0.1.0",
diff --git a/pkgs/by-name/ma/madness-interactive-reloaded/package.nix b/pkgs/by-name/ma/madness-interactive-reloaded/package.nix
index 3c2c47ba654b..f2790e9f48b4 100644
--- a/pkgs/by-name/ma/madness-interactive-reloaded/package.nix
+++ b/pkgs/by-name/ma/madness-interactive-reloaded/package.nix
@@ -62,6 +62,9 @@ buildDotnetModule rec {
   pname = "madness-interactive-reloaded";
   version = "0.51.1-beta";
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "studio-minus";
     repo = "madness-interactive-reloaded";
@@ -83,7 +86,7 @@ buildDotnetModule rec {
     })
   ];
 
-  # Upstream PR #426 adds SkiaSharp.NativeAssets.Linux 3.116.1 while Walgelijk 0.30.0 uses
+# Upstream PR #426 adds SkiaSharp.NativeAssets.Linux 3.116.1 while Walgelijk 0.30.0 uses
   # SkiaSharp 2.88.9, causing SkiaSharp.SKData to fail initialization (ABI 116 vs 88).
   # Pin the Linux native assets to 2.88.9 to match the managed assembly.
   postPatch = ''
@@ -97,10 +100,13 @@ buildDotnetModule rec {
   executables = [ "MIR" ];
   nugetDeps = ./deps.json;
 
-  dotnet-sdk = dotnetCorePackages.sdk_9_0;
+  dotnet-sdk = dotnetCorePackages.combinePackages [
+    dotnetCorePackages.sdk_9_0
+    dotnetCorePackages.sdk_8_0
+  ];
   dotnet-runtime = dotnetCorePackages.runtime_9_0;
 
-  DOTNET_ROOT = "${dotnet-sdk}/share/dotnet";
+  env.DOTNET_ROOT = "${dotnet-sdk}/share/dotnet";
 
   dotnetFlags = [
     "-p:PublishTrimmed=true"
