From: "Michael Fellinger" <michael.fellinger@iohk.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fix shebangs
Date: Tue, 12 Jan 2021 18:37:27 +0000
Message-ID: <109137.patch.ed7f8f2e5505@nixpkgs.nixlore.dev>
In-Reply-To: <109137@nixpkgs.nixlore.dev>
References: <109137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109137/commits/ed7f8f2e5505f5a50181d4b3c1a438125fa1025e
X-GitHub-Login: manveru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/crystal/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/compilers/crystal/default.nix b/pkgs/development/compilers/crystal/default.nix
index 0ace14f0dfdc..141292a29ce2 100644
--- a/pkgs/development/compilers/crystal/default.nix
+++ b/pkgs/development/compilers/crystal/default.nix
@@ -57,6 +57,7 @@ let
     buildCommand = ''
       mkdir -p $out
       tar --strip-components=1 -C $out -xf ${src}
+      patchShebangs $out
     '';
   };
 
