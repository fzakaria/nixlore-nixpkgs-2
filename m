From: "Jonathan Ringer" <jonringer117@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bison: only run install check
Date: Sat, 09 Jul 2022 17:26:10 +0000
Message-ID: <180879.patch.2d8f2d938c8c@nixpkgs.nixlore.dev>
In-Reply-To: <180879@nixpkgs.nixlore.dev>
References: <180879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180879/commits/2d8f2d938c8c5444ce9a5e0da279e6fde5644952
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Install check appears to run
the normal check target as well.
This introduces a scenario where
a large test suite is being ran twice.
---
 pkgs/development/tools/parsing/bison/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/tools/parsing/bison/default.nix b/pkgs/development/tools/parsing/bison/default.nix
index f9a3b17cd7cb..43ef3ffa3e19 100644
--- a/pkgs/development/tools/parsing/bison/default.nix
+++ b/pkgs/development/tools/parsing/bison/default.nix
@@ -28,7 +28,8 @@ stdenv.mkDerivation rec {
 
   enableParallelBuilding = true;
 
-  doCheck = true;
+  # Normal check and install check largely execute the same test suite
+  doCheck = false;
   doInstallCheck = true;
 
   meta = {
