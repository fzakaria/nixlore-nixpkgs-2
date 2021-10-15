From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] trivial-builders/test: Add self-referential test case
Date: Fri, 15 Oct 2021 10:22:46 +0000
Message-ID: <141746.patch.569f2054b162@nixpkgs.nixlore.dev>
In-Reply-To: <141746@nixpkgs.nixlore.dev>
References: <141746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141746/commits/569f2054b16225543fec8ea4e50486fa76551c95
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A small oversight of mine when I wrote the test.
---
 pkgs/build-support/trivial-builders/test.sh         | 2 +-
 pkgs/build-support/trivial-builders/test/sample.nix | 3 +++
 2 files changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/build-support/trivial-builders/test.sh b/pkgs/build-support/trivial-builders/test.sh
index b7c4726a9be0..1d5cef206f65 100755
--- a/pkgs/build-support/trivial-builders/test.sh
+++ b/pkgs/build-support/trivial-builders/test.sh
@@ -23,7 +23,7 @@ set -euo pipefail
 # set -x
 # PS4='+(${BASH_SOURCE}:${LINENO}): ${FUNCNAME[0]:+${FUNCNAME[0]}(): }'
 
-cd "$(dirname ${BASH_SOURCE[0]})"  # nixpkgs root
+cd "$(dirname ${BASH_SOURCE[0]})"
 
 if [[ -z ${SAMPLE:-} ]]; then
   sample=( `nix-build test/sample.nix` )
diff --git a/pkgs/build-support/trivial-builders/test/sample.nix b/pkgs/build-support/trivial-builders/test/sample.nix
index 27aee6b73dbe..04ed0ba187ea 100644
--- a/pkgs/build-support/trivial-builders/test/sample.nix
+++ b/pkgs/build-support/trivial-builders/test/sample.nix
@@ -4,6 +4,7 @@ let
     figlet
     hello
     writeText
+    runCommand
     ;
 in
 {
@@ -12,6 +13,8 @@ in
   norefs = writeText "hi" "hello";
   helloRef = writeText "hi" "hello ${hello}";
   helloFigletRef = writeText "hi" "hello ${hello} ${figlet}";
+  selfRef = runCommand "self-ref" {} "echo $out >$out";
+  selfRef2 = runCommand "self-ref-2" {} ''echo "${figlet}, $out" >$out'';
   inherit (pkgs)
     emptyFile
     emptyDirectory
