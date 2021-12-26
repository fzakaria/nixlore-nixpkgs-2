From: "Alexander Kiselyov" <aleksandr.kiselyov@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.einops: fixed tests (#152049)
Date: Sun, 26 Dec 2021 23:25:16 +0000
Message-ID: <152291.patch.4792183a815d@nixpkgs.nixlore.dev>
In-Reply-To: <152291@nixpkgs.nixlore.dev>
References: <152291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152291/commits/4792183a815dbef18b59612a0f203fe4a86e85f7
X-GitHub-Login: yl3dy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tests now utilize a separate HOME created via `mktemp`: using just TMPDIR
makes `test_layers::test_torch_layer` sometimes fail.
---
 pkgs/development/python-modules/einops/default.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/einops/default.nix b/pkgs/development/python-modules/einops/default.nix
index a2de3a70971d..07ac0183ac2b 100644
--- a/pkgs/development/python-modules/einops/default.nix
+++ b/pkgs/development/python-modules/einops/default.nix
@@ -43,8 +43,14 @@ buildPythonPackage rec {
   EINOPS_SKIP_CUPY = 1;
 
   checkPhase = ''
-    export HOME=$TMPDIR
+    runHook preCheck
+
+    # Leftover files in a $TMPDIR can screw tests up, so creating a separate dir
+    export HOME=$(mktemp -d)
     nosetests -v -w tests
+    rm -rf $HOME
+
+    runHook postCheck
   '';
 
   meta = {
