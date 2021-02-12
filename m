From: "Luflosi" <luflosi@luflosi.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] flashbench: use fetchFromGitHub instead of fetchgit
Date: Fri, 12 Feb 2021 12:27:27 +0000
Message-ID: <112897.patch.75c9f144d354@nixpkgs.nixlore.dev>
In-Reply-To: <112897@nixpkgs.nixlore.dev>
References: <112897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112897/commits/75c9f144d3545340c856617618eae47eabab9b2f
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/flashbench/default.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/os-specific/linux/flashbench/default.nix b/pkgs/os-specific/linux/flashbench/default.nix
index 9c14fde319df..0d9d8e6c2489 100644
--- a/pkgs/os-specific/linux/flashbench/default.nix
+++ b/pkgs/os-specific/linux/flashbench/default.nix
@@ -1,11 +1,12 @@
-{ lib, stdenv, fetchgit }:
+{ lib, stdenv, fetchFromGitHub }:
 
 stdenv.mkDerivation {
   pname = "flashbench";
   version = "2012-06-06";
 
-  src = fetchgit {
-    url = "https://github.com/bradfa/flashbench.git";
+  src = fetchFromGitHub {
+    owner = "bradfa";
+    repo = "flashbench";
     rev = "2e30b1968a66147412f21002ea844122a0d5e2f0";
     sha256 = "037rhd2alwfip9qk78cy8fwwnc2kdyzccsyc7v2zpmvl4vvpvnhg";
   };
