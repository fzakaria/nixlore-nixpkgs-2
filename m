From: "Albert Lloveras" <albert.l@canva.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Use darwin.apple_sdk_11_0.callPackage
Date: Tue, 10 Jan 2023 23:26:12 +0000
Message-ID: <210121.patch.458d4dc1cc69@nixpkgs.nixlore.dev>
In-Reply-To: <210121@nixpkgs.nixlore.dev>
References: <210121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210121/commits/458d4dc1cc6977602d7e4aa74208599c408636ec
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit b86dab08a2695a511292977f2568eef09174b8a6)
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
index 1f0ede992bfb..670d924f5ed6 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -16427,7 +16427,7 @@ with pkgs;
 
   bazel-remote = callPackage ../development/tools/build-managers/bazel/bazel-remote { };
 
-  bazel-watcher = callPackage ../development/tools/bazel-watcher {
+  bazel-watcher = darwin.apple_sdk_11_0.callPackage ../development/tools/bazel-watcher {
     go = go_1_18;
   };
 
