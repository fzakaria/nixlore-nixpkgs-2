From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] darwin.apple_sdk_11_0: inherit stdenv in rustPlatform
Date: Wed, 04 Jan 2023 17:22:32 +0000
Message-ID: <209065.patch.98a10c0996f2@nixpkgs.nixlore.dev>
In-Reply-To: <209065@nixpkgs.nixlore.dev>
References: <209065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209065/commits/98a10c0996f2b6a777a9bd3a69280c1447472ff5
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/darwin/apple-sdk-11.0/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/os-specific/darwin/apple-sdk-11.0/default.nix b/pkgs/os-specific/darwin/apple-sdk-11.0/default.nix
index a4f71f12821d..d9191c71ee85 100644
--- a/pkgs/os-specific/darwin/apple-sdk-11.0/default.nix
+++ b/pkgs/os-specific/darwin/apple-sdk-11.0/default.nix
@@ -71,6 +71,10 @@ let
         apple_sdk = prev.darwin.apple_sdk_11_0;
         CF = prev.darwin.apple_sdk_11_0.CoreFoundation;
       });
+      rustPlatform = pkgs.makeRustPlatform {
+        inherit (pkgs) rustc cargo;
+        inherit (pkgs.darwin.apple_sdk_11_0) stdenv;
+      };
       xcbuild = xcodebuild;
     });
 
