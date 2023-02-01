From: "Thomas Gerbet" <thomas@gerbet.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libde265: 1.0.9 -> 1.0.10
Date: Wed, 01 Feb 2023 09:14:57 +0000
Message-ID: <213939.patch.d35c83a9c7e3@nixpkgs.nixlore.dev>
In-Reply-To: <213939@nixpkgs.nixlore.dev>
References: <213939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213939/commits/d35c83a9c7e3a813fef995d74a9967e97099c666
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes:
* CVE-2020-21594
* CVE-2020-21595
* CVE-2020-21596
* CVE-2020-21597
* CVE-2020-21598
* CVE-2020-21599
* CVE-2020-21600
* CVE-2020-21601
* CVE-2020-21602
* CVE-2020-21603
* CVE-2020-21604
* CVE-2020-21605
* CVE-2020-21606
* CVE-2022-1253
* CVE-2022-43236
* CVE-2022-43237
* CVE-2022-43238
* CVE-2022-43239
* CVE-2022-43240
* CVE-2022-43241
* CVE-2022-43242
* CVE-2022-43243
* CVE-2022-43244
* CVE-2022-43245
* CVE-2022-43248
* CVE-2022-43249
* CVE-2022-43250
* CVE-2022-43252
* CVE-2022-43253
* CVE-2022-47655

https://github.com/strukturag/libde265/releases/tag/v1.0.10
(cherry picked from commit 2ba48bd164a569c31b051eb7fed531d41f3bafe4)
---
 pkgs/development/libraries/libde265/default.nix | 14 ++++++++++++--
 1 file changed, 12 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/libde265/default.nix b/pkgs/development/libraries/libde265/default.nix
index 18b8d6ba5d6f..7cbcbe238ea1 100644
--- a/pkgs/development/libraries/libde265/default.nix
+++ b/pkgs/development/libraries/libde265/default.nix
@@ -1,6 +1,7 @@
 { lib
 , stdenv
 , fetchFromGitHub
+, fetchpatch
 , autoreconfHook
 , pkg-config
 
@@ -12,16 +13,25 @@
 }:
 
 stdenv.mkDerivation rec {
-  version = "1.0.9";
+  version = "1.0.10";
   pname = "libde265";
 
   src = fetchFromGitHub {
     owner = "strukturag";
     repo = "libde265";
     rev = "v${version}";
-    sha256 = "sha256-OpiQapppuKCR27tIG5OW+KiNMP9ysv7CaobiBOW6VUI=";
+    sha256 = "sha256-d2TJKPvOAqLe+ZO1+Rd/yRIn3W1u1q62ZH20/9N2Shw=";
   };
 
+  patches = [
+    (fetchpatch {
+      name = "revert-cmake-change-pkg-config.patch";
+      url = "https://github.com/strukturag/libde265/commit/388b61459c2abe2b949114ab54e83fb4dbfa8ba0.patch";
+      sha256 = "sha256-b6wwSvZpK7lIu0uD1SqK2zGBUjb/25+JW1Pf1fvHc0I=";
+      revert = true;
+    })
+  ];
+
   nativeBuildInputs = [ autoreconfHook pkg-config ];
 
   enableParallelBuilding = true;
