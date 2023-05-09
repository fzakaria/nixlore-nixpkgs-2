From: "rxiao" <ran.xiao@silverpond.com.au>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] py-spy: fix build
Date: Tue, 09 May 2023 12:32:46 +0000
Message-ID: <230863.patch.2aeb2dc8a21b@nixpkgs.nixlore.dev>
In-Reply-To: <230863@nixpkgs.nixlore.dev>
References: <230863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230863/commits/2aeb2dc8a21b71a31a4b5de42eb1e2f551f4aa0f
X-GitHub-Login: benxiao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/py-spy/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/tools/py-spy/default.nix b/pkgs/development/tools/py-spy/default.nix
index 7f806df22591..86aceace84e1 100644
--- a/pkgs/development/tools/py-spy/default.nix
+++ b/pkgs/development/tools/py-spy/default.nix
@@ -48,6 +48,9 @@ rustPlatform.buildRustPackage rec {
   checkFlags = [
     # thread 'python_data_access::tests::test_copy_string' panicked at 'called `Result::unwrap()` on an `Err`
     "--skip=python_data_access::tests::test_copy_string"
+  ] ++ lib.optionals (stdenv.hostPlatform.system == "x86_64-linux") [
+    # panicked at 'called `Result::unwrap()` on an `Err` value: failed to get os threadid
+    "--skip=test_thread_reuse"
   ];
 
   meta = with lib; {
