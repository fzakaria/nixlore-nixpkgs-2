From: "Tobias Bergkvist" <tobias@bergkv.ist>
To: nixpkgs@nixlore.dev
Subject: [PATCH 49/49] Change default cc from gcc to stdenv.cc.cc to reduce closure size on darwin
Date: Wed, 26 May 2021 23:51:00 +0000
Message-ID: <124556.patch.39b0aa415c67@nixpkgs.nixlore.dev>
In-Reply-To: <124556@nixpkgs.nixlore.dev>
References: <124556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124556/commits/39b0aa415c67b6bcaabbb7110344503cc184575a
X-GitHub-Login: bergkvist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: pennae <82953136+pennae@users.noreply.github.com>
---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ce6d8feb0d8e..3f3dd0342995 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -617,7 +617,7 @@ in
       makeSetupHook { deps = [ dieHook ]; } script;
   in
     lib.makeOverridable f {
-      cc = gcc;
+      cc = stdenv.cc.cc;
       sanitizers = [ "undefined" "address" ];
     };
 
