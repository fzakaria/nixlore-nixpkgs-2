From: "MaxHearnden" <maxoscarhearnden@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Fix issues raised at review
Date: Thu, 20 Apr 2023 16:01:15 +0000
Message-ID: <227295.patch.d251d754dfa6@nixpkgs.nixlore.dev>
In-Reply-To: <227295@nixpkgs.nixlore.dev>
References: <227295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227295/commits/d251d754dfa631d6cb7e760582442d732b1664df
X-GitHub-Login: MaxHearnden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The issues can be found at https://github.com/NixOS/nixpkgs/pull/227295.
The review was quite helpful.
---
 .../version-management/git-cache/default.nix           | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/version-management/git-cache/default.nix b/pkgs/applications/version-management/git-cache/default.nix
index 0286177ef288..147570c7afd1 100644
--- a/pkgs/applications/version-management/git-cache/default.nix
+++ b/pkgs/applications/version-management/git-cache/default.nix
@@ -1,6 +1,6 @@
 {fetchFromGitHub, lib, stdenv}:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "git-cache";
   version = "2018-06-18";
 
@@ -8,7 +8,7 @@ stdenv.mkDerivation rec {
     owner = "Seb35";
     repo = "git-cache";
     rev = "354f661e40b358c5916c06957bd6b2c65426f452";
-    sha256 = "sha256-V7rQOy+s9Lzdc+RTA2QGPfyavw4De/qQ+tWrzYtO2qA=";
+    hash = "sha256-V7rQOy+s9Lzdc+RTA2QGPfyavw4De/qQ+tWrzYtO2qA=";
   };
 
   dontBuild = true;
@@ -19,9 +19,9 @@ stdenv.mkDerivation rec {
 
   meta = with lib; {
     homepage = "https://github.com/Seb35/git-cache";
-    license = lib.licenses.wtfpl;
+    license = licenses.wtfpl;
     description = "A program to add and manage a system-wide or user-wide cache for remote git repositories";
-    platforms = with platforms; linux ++ darwin;
-    maintainers = [];
+    platforms = platforms.unix;
+    maintainers = with maintainers; [ maxhearnden ];
   };
 }
