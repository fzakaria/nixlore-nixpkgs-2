From: "Ben Kelly" <31394095+bezmuth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] Fix the test if statement
Date: Fri, 05 Aug 2022 03:04:56 +0000
Message-ID: <185173.patch.e9a27ca6f6a0@nixpkgs.nixlore.dev>
In-Reply-To: <185173@nixpkgs.nixlore.dev>
References: <185173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185173/commits/e9a27ca6f6a0810ac91892e373a5fd671ad35e26
X-GitHub-Login: bezmuth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../applications/networking/instant-messengers/dino/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/instant-messengers/dino/default.nix b/pkgs/applications/networking/instant-messengers/dino/default.nix
index 6db81e442976..1e8f23e189de 100644
--- a/pkgs/applications/networking/instant-messengers/dino/default.nix
+++ b/pkgs/applications/networking/instant-messengers/dino/default.nix
@@ -84,7 +84,7 @@ stdenv.mkDerivation rec {
   ./signal-protocol-vala-test
   TEST2=$?
   set +x
-  if [ $TEST1 != 0 ] && [ $TEST2 != 0 ]; then
+  if [ $TEST1 != 0 ] || [ $TEST2 != 0 ]; then
     echo "tests failed"
     exit 1;
   else
