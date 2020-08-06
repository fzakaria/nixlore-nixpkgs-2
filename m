From: "Yves Fischer" <yvesf+git@xapek.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tinygo: include files from gen-device
Date: Thu, 06 Aug 2020 14:37:58 +0000
Message-ID: <94794.patch.c059f5299cfc@nixpkgs.nixlore.dev>
In-Reply-To: <94794@nixpkgs.nixlore.dev>
References: <94794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94794/commits/c059f5299cfcbea02c11e6ace0bfbd6602cff3f9
X-GitHub-Login: yvesf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/tinygo/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/tinygo/default.nix b/pkgs/development/compilers/tinygo/default.nix
index 5d9ee3b7ced1..3ad3f85071ac 100644
--- a/pkgs/development/compilers/tinygo/default.nix
+++ b/pkgs/development/compilers/tinygo/default.nix
@@ -12,7 +12,8 @@ buildGoModule rec {
     owner = "tinygo-org";
     repo = "tinygo";
     rev = "v${version}";
-    sha256 = "0das5z5y2x1970yi9c4yssxvwrrjhdmsj495q0r5mb02amvc954v";
+    sha256 = "1shvqqyxhaffbwakh48ma3hwj39phw06ylqap53pwqcpv970czsm";
+    fetchSubmodules = true;
   };
 
   overrideModAttrs = (_: {
@@ -34,6 +35,7 @@ buildGoModule rec {
 
   postInstall = ''
     mkdir -p $out/share/tinygo
+    make gen-device
     cp -a lib src targets $out/share/tinygo
     wrapProgram $out/bin/tinygo --prefix "TINYGOROOT" : "$out/share/tinygo"
     ln -sf $out/bin $out/share/tinygo
