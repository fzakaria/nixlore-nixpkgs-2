From: =?utf-8?q?St=C3=A9phan_Kochen?= <git@stephank.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] apple_sdk_11_0: simplify SDK unpacking
Date: Sat, 15 Oct 2022 20:46:31 +0000
Message-ID: <196197.patch.a0537d633fdb@nixpkgs.nixlore.dev>
In-Reply-To: <196197@nixpkgs.nixlore.dev>
References: <196197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196197/commits/a0537d633fdbd90f26808df5ca0a890cb4d6ebdf
X-GitHub-Login: stephank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The SDK was missing SDKSettings files. This is usually not a problem for
Nix builds, because we generate our own fake SDK structure when
necessary (in xcbuild), but not having these files blocks using the
upstream Apple SDK in tooling such as gen-frameworks.py.
---
 pkgs/os-specific/darwin/apple-sdk-11.0/default.nix | 10 ++--------
 pkgs/os-specific/darwin/gen-frameworks.py          |  6 ++++++
 2 files changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/os-specific/darwin/apple-sdk-11.0/default.nix b/pkgs/os-specific/darwin/apple-sdk-11.0/default.nix
index 8c9e16a6ca9a..1133cca002a8 100644
--- a/pkgs/os-specific/darwin/apple-sdk-11.0/default.nix
+++ b/pkgs/os-specific/darwin/apple-sdk-11.0/default.nix
@@ -31,10 +31,7 @@ let
     };
 
     installPhase = ''
-      cd Library/Developer/CommandLineTools/SDKs/MacOSX11.1.sdk
-
-      mkdir $out
-      cp -r System usr $out/
+      mv Library/Developer/CommandLineTools/SDKs/MacOSX11.1.sdk $out
     '';
   };
 
@@ -49,10 +46,7 @@ let
     };
 
     installPhase = ''
-      cd Library/Developer/CommandLineTools
-
-      mkdir $out
-      cp -r Library usr $out/
+      mv Library/Developer/CommandLineTools $out
     '';
   };
 
diff --git a/pkgs/os-specific/darwin/gen-frameworks.py b/pkgs/os-specific/darwin/gen-frameworks.py
index f6e981952f42..ec2a6c7c16ec 100755
--- a/pkgs/os-specific/darwin/gen-frameworks.py
+++ b/pkgs/os-specific/darwin/gen-frameworks.py
@@ -3,6 +3,12 @@
 
 """
 Generate a frameworks.nix for a macOS SDK.
+
+You may point this tool at an Xcode bundled SDK, but more ideal is using the
+SDK from Nixpkgs. For example:
+
+SDK_PATH="$(nix-build --no-link -A darwin.apple_sdk_11_0.MacOSX-SDK)"
+./gen-frameworks.py "$SDK_PATH" > ./new-frameworks.nix
 """
 
 import json
