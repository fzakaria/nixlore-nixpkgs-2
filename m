From: "Albert Lloveras" <albert.l@canva.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Use darwin.apple_sdk_11_0.callPackage
Date: Mon, 19 Dec 2022 22:40:32 +0000
Message-ID: <206934.patch.b86dab08a269@nixpkgs.nixlore.dev>
In-Reply-To: <206934@nixpkgs.nixlore.dev>
References: <206934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206934/commits/b86dab08a2695a511292977f2568eef09174b8a6
X-GitHub-Login: alloveras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/darwin/apple-sdk-11.0/frameworks.nix | 2 +-
 pkgs/top-level/all-packages.nix                       | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/darwin/apple-sdk-11.0/frameworks.nix b/pkgs/os-specific/darwin/apple-sdk-11.0/frameworks.nix
index dc4ab1955b50..8c2a9a4d5484 100644
--- a/pkgs/os-specific/darwin/apple-sdk-11.0/frameworks.nix
+++ b/pkgs/os-specific/darwin/apple-sdk-11.0/frameworks.nix
@@ -159,7 +159,7 @@
   ScreenSaver                      = {};
   ScreenTime                       = {};
   ScriptingBridge                  = {};
-  Security                         = { inherit IOKit libDER; };
+  Security                         = { inherit IOKit libDER xpc; };
   SecurityFoundation               = { inherit Security; };
   SecurityInterface                = { inherit Security SecurityFoundation; };
   SensorKit                        = {};
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ba55fe01ec16..fcc4a849548e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -16683,7 +16683,7 @@ with pkgs;
 
   bazel-remote = callPackage ../development/tools/build-managers/bazel/bazel-remote { };
 
-  bazel-watcher = callPackage ../development/tools/bazel-watcher {
+  bazel-watcher = darwin.apple_sdk_11_0.callPackage ../development/tools/bazel-watcher {
     go = go_1_18;
   };
 
