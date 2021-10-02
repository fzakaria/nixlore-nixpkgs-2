From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] cbqn: run mlochbaum/BQN test suite
Date: Sat, 02 Oct 2021 11:58:14 +0000
Message-ID: <140268.patch.01da84bc4f12@nixpkgs.nixlore.dev>
In-Reply-To: <140268@nixpkgs.nixlore.dev>
References: <140268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140268/commits/01da84bc4f124c0e299aaab277a73277f961aa49
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

test.bqn and precompiled.bqn from the CBQN repo will have to wait as
they depend on dbqn for some reason.
---
 pkgs/development/interpreters/bqn/cbqn/default.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/interpreters/bqn/cbqn/default.nix b/pkgs/development/interpreters/bqn/cbqn/default.nix
index e80844f1b724..0f2cbdf8339e 100644
--- a/pkgs/development/interpreters/bqn/cbqn/default.nix
+++ b/pkgs/development/interpreters/bqn/cbqn/default.nix
@@ -66,6 +66,13 @@ stdenv.mkDerivation rec {
      runHook postInstall
   '';
 
+  doInstallCheck = with stdenv; hostPlatform.isCompatible buildPlatform;
+  installCheckPhase = ''
+    runHook preInstallCheck
+    "$out/bin/bqn" "${mlochbaum-bqn}/test/this.bqn" | grep "All passed"
+    runHook postInstallCheck
+  '';
+
   meta = with lib; {
     homepage = "https://github.com/dzaima/CBQN/";
     description = "BQN implementation in C";
@@ -75,4 +82,3 @@ stdenv.mkDerivation rec {
   };
 }
 # TODO: factor BQN
-# TODO: test suite (dependent on BQN from mlochbaum)
