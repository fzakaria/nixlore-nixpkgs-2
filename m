From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] cbqn: build compilation units individually
Date: Sat, 02 Oct 2021 11:58:16 +0000
Message-ID: <140268.patch.6b24ef2f7ce4@nixpkgs.nixlore.dev>
In-Reply-To: <140268@nixpkgs.nixlore.dev>
References: <140268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140268/commits/6b24ef2f7ce4d41f493ba51297b7e8d9853d2485
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This should improve performance according to upstream. Setting
`buildFlags` can be used to override the target specification to
e. g. `o3n` (meaning -march=native) which we can't do when building
binary cache.
---
 pkgs/development/interpreters/bqn/cbqn/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/interpreters/bqn/cbqn/default.nix b/pkgs/development/interpreters/bqn/cbqn/default.nix
index b558ca192374..1eff3dce9c3b 100644
--- a/pkgs/development/interpreters/bqn/cbqn/default.nix
+++ b/pkgs/development/interpreters/bqn/cbqn/default.nix
@@ -53,7 +53,6 @@ stdenv.mkDerivation {
 
   makeFlags = [
     "CC=${stdenv.cc.targetPrefix}cc"
-    "single-o3"
   ];
 
   installPhase = ''
