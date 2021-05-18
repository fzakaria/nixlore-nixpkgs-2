From: =?utf-8?q?St=C3=A9phan_Kochen?= <git@stephank.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] spass: fix darwin build
Date: Tue, 18 May 2021 12:12:19 +0000
Message-ID: <123509.patch.3ae4f82fd2bb@nixpkgs.nixlore.dev>
In-Reply-To: <123509@nixpkgs.nixlore.dev>
References: <123509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123509/commits/3ae4f82fd2bb2644569af2a4016d887d39e730bc
X-GitHub-Login: stephank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/logic/spass/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/science/logic/spass/default.nix b/pkgs/applications/science/logic/spass/default.nix
index 77b297b4fbbb..3e68558bc4e4 100644
--- a/pkgs/applications/science/logic/spass/default.nix
+++ b/pkgs/applications/science/logic/spass/default.nix
@@ -22,7 +22,7 @@ stdenv.mkDerivation {
   nativeBuildInputs = [ bison flex ];
 
   buildPhase = ''
-    make RM="rm -f" proparser.c ${extraTools} opt
+    make CC="${stdenv.cc.targetPrefix}cc" RM="rm -f" proparser.c ${extraTools} opt
   '';
   installPhase = ''
     mkdir -p $out/bin
