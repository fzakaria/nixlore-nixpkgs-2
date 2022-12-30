From: "Shawn8901" <shawn8901@googlemail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] cc-wrapper: add microarchitecture levels
Date: Fri, 30 Dec 2022 19:16:13 +0000
Message-ID: <208398.patch.a9ed93733504@nixpkgs.nixlore.dev>
In-Reply-To: <208398@nixpkgs.nixlore.dev>
References: <208398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208398/commits/a9ed93733504a95250588e53b74f598f19e1b262
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/cc-wrapper/default.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/build-support/cc-wrapper/default.nix b/pkgs/build-support/cc-wrapper/default.nix
index d2a1ed39ee07..a88691c57955 100644
--- a/pkgs/build-support/cc-wrapper/default.nix
+++ b/pkgs/build-support/cc-wrapper/default.nix
@@ -89,6 +89,10 @@ let
         znver1         = versionAtLeast ccVersion "6.0";
         znver2         = versionAtLeast ccVersion "9.0";
         znver3         = versionAtLeast ccVersion "11.0";
+        # Microarchitecture levels
+        x86-64-v2      = versionAtLeast ccVersion "11.0";
+        x86-64-v3      = versionAtLeast ccVersion "11.0";
+        x86-64-v4      = versionAtLeast ccVersion "11.0";
       }.${arch} or true
     else if isClang then
       { # Intel
@@ -99,6 +103,10 @@ let
         # AMD
         znver1         = versionAtLeast ccVersion "4.0";
         znver2         = versionAtLeast ccVersion "9.0";
+        # Microarchitecture levels
+        x86-64-v2      = versionAtLeast ccVersion "12.0";
+        x86-64-v3      = versionAtLeast ccVersion "12.0";
+        x86-64-v4      = versionAtLeast ccVersion "12.0";
       }.${arch} or true
     else
       false;
