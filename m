From: "Bas van Dijk" <bas@dfinity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pgmanage: use a valid version number
Date: Tue, 30 May 2023 04:50:52 +0000
Message-ID: <234933.patch.e014c1146e4e@nixpkgs.nixlore.dev>
In-Reply-To: <234933@nixpkgs.nixlore.dev>
References: <234933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234933/commits/e014c1146e4e0e8197996b46701b3fe04fa71159
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 8195adcf53b2fd4cb4b0eeb439ec8ce2a6ec2770)
---
 pkgs/applications/misc/pgmanage/default.nix | 11 ++++-------
 1 file changed, 4 insertions(+), 7 deletions(-)

diff --git a/pkgs/applications/misc/pgmanage/default.nix b/pkgs/applications/misc/pgmanage/default.nix
index ba996181c011..eac927ad3b2c 100644
--- a/pkgs/applications/misc/pgmanage/default.nix
+++ b/pkgs/applications/misc/pgmanage/default.nix
@@ -1,18 +1,15 @@
 { lib, stdenv, fetchFromGitHub, postgresql, openssl, nixosTests } :
-let
+stdenv.mkDerivation rec {
+  pname = "pgmanage";
   # The last release 11.0.1 from 2018 fails the NixOS test
   # probably because of PostgreSQL-12 incompatibility.
   # Fortunately the latest master does succeed the test.
-  rev = "a028604416be382d6d310bc68b4e7c3cd16020fb";
-in
-stdenv.mkDerivation rec {
-  pname = "pgmanage";
-  version = "11.0.1-git-${builtins.substring 0 7 rev}";
+  version = "unstable-2022-05-11";
 
   src = fetchFromGitHub {
     owner  = "pgManage";
     repo   = "pgManage";
-    inherit rev;
+    rev    = "a028604416be382d6d310bc68b4e7c3cd16020fb";
     sha256 = "sha256-ibCzZrqfbio1wBVFKB6S/wdRxnCc7s3IQdtI9txxhaM=";
   };
 
