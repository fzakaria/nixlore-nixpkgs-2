From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] cbqn: mark derivations built using bytecode
Date: Sat, 02 Oct 2021 11:58:17 +0000
Message-ID: <140268.patch.5f5ef80b6048@nixpkgs.nixlore.dev>
In-Reply-To: <140268@nixpkgs.nixlore.dev>
References: <140268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140268/commits/5f5ef80b60486f54f0b791d9906bb76df7ee7c1d
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Having the pname set makes the bootstrapping a bit clearer when using
nix-store(1) to inspect the derivation dependencies.
---
 pkgs/development/interpreters/bqn/cbqn/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/interpreters/bqn/cbqn/default.nix b/pkgs/development/interpreters/bqn/cbqn/default.nix
index 1eff3dce9c3b..d22025308766 100644
--- a/pkgs/development/interpreters/bqn/cbqn/default.nix
+++ b/pkgs/development/interpreters/bqn/cbqn/default.nix
@@ -21,7 +21,7 @@ let
 in
 
 stdenv.mkDerivation {
-  pname = "cbqn";
+  pname = "cbqn" + lib.optionalString (bqn-path == null) "-bytecode";
   version = "0.0.0+unstable=2021-09-29";
 
   src = fetchFromGitHub {
