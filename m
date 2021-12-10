From: "Tobias Bergkvist" <tobias@bergkv.ist>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] makeBinaryWrapper: Switch from stdenv.cc.cc to stdenv.cc
Date: Fri, 10 Dec 2021 15:32:22 +0000
Message-ID: <150079.patch.3104da40851e@nixpkgs.nixlore.dev>
In-Reply-To: <150079@nixpkgs.nixlore.dev>
References: <150079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150079/commits/3104da40851eb23a52275fd082a8fab2147e2a94
X-GitHub-Login: bergkvist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

"${stdenv.cc.cc}/bin" does not contain a cc-symlink, since this is the unwrapped version of the compiler - however "${stdenv.cc}/bin" does.
---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a6d79f5cc134..a6f1f8f4d28c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -699,7 +699,7 @@ with pkgs;
       makeSetupHook { deps = [ dieHook ]; } script;
   in
     lib.makeOverridable f {
-      cc = stdenv.cc.cc;
+      cc = stdenv.cc;
       sanitizers = [ "undefined" "address" ];
     };
 
