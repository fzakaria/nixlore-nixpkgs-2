From: "sternenseemann" <0rpkxez4ksa01gb3typccl0i@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] re2: 20201001 -> 20210401
Date: Sat, 17 Apr 2021 19:34:50 +0000
Message-ID: <119742.patch.487a99b89e6a@nixpkgs.nixlore.dev>
In-Reply-To: <119742@nixpkgs.nixlore.dev>
References: <119742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119742/commits/487a99b89e6aac9947c2ff8f52ed5dfd95ce4a05
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/re2/default.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/re2/default.nix b/pkgs/development/libraries/re2/default.nix
index 2d8d00597647..56703f142346 100644
--- a/pkgs/development/libraries/re2/default.nix
+++ b/pkgs/development/libraries/re2/default.nix
@@ -1,14 +1,18 @@
 { lib, stdenv, fetchFromGitHub }:
 
+let
+  rev = "2021-04-01";
+in
+
 stdenv.mkDerivation {
   pname = "re2";
-  version = "20201001";
+  version = builtins.replaceStrings [ "-" ] [ "" ] rev;
 
   src = fetchFromGitHub {
     owner = "google";
     repo = "re2";
-    rev = "2020-10-01";
-    sha256 = "0a5f7av1pk6p3jxc2w6prl00lyrplap97m68hnhw7jllnwljk0bx";
+    inherit rev;
+    sha256 = "1iia0883lssj7ckbsr0n7yb3gdw24c8wnl2q5hhzlml23h4ipbh3";
   };
 
   preConfigure = ''
