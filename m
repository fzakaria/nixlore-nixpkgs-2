From: "bezmuth" <benkel97@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] dino: simplify checkPhase
Date: Fri, 05 Aug 2022 03:04:57 +0000
Message-ID: <185173.patch.3dc237306e8f@nixpkgs.nixlore.dev>
In-Reply-To: <185173@nixpkgs.nixlore.dev>
References: <185173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185173/commits/3dc237306e8f20b1f8af52efef92abf7530147cc
X-GitHub-Login: bezmuth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../instant-messengers/dino/default.nix       | 19 +++++--------------
 1 file changed, 5 insertions(+), 14 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/dino/default.nix b/pkgs/applications/networking/instant-messengers/dino/default.nix
index 1e8f23e189de..3cee984d95d6 100644
--- a/pkgs/applications/networking/instant-messengers/dino/default.nix
+++ b/pkgs/applications/networking/instant-messengers/dino/default.nix
@@ -77,20 +77,11 @@ stdenv.mkDerivation rec {
 
   doCheck = true;
   checkPhase = ''
-  echo "================= Running built tests ================="
-  set -x
-  ./xmpp-vala-test
-  TEST1=$?
-  ./signal-protocol-vala-test
-  TEST2=$?
-  set +x
-  if [ $TEST1 != 0 ] || [ $TEST2 != 0 ]; then
-    echo "tests failed"
-    exit 1;
-  else
-    echo "tests succeeded"
-  fi
-  echo "================= /Running built tests ================="
+    runHook preCheck
+    set -e
+    ./xmpp-vala-test
+    ./signal-protocol-vala-test
+    runHook postCheck
   '';
 
   # Dino looks for plugins with a .so filename extension, even on macOS where
