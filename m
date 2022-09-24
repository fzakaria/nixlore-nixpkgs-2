From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] abi-dumper: fix cross compilation
Date: Sat, 24 Sep 2022 06:49:09 +0000
Message-ID: <192708.patch.1239f60910ee@nixpkgs.nixlore.dev>
In-Reply-To: <192708@nixpkgs.nixlore.dev>
References: <192708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192708/commits/1239f60910ee3cfaaa9db7242e46e459297286b7
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/misc/abi-dumper/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/misc/abi-dumper/default.nix b/pkgs/development/tools/misc/abi-dumper/default.nix
index 6dd2bf41ba6f..a5ab94ca9367 100644
--- a/pkgs/development/tools/misc/abi-dumper/default.nix
+++ b/pkgs/development/tools/misc/abi-dumper/default.nix
@@ -18,7 +18,7 @@ stdenv.mkDerivation rec {
       --replace '"ctags"' '"${ctags}/bin/ctags"'
   '';
 
-  buildInputs = [ elfutils ctags perl vtable-dumper ];
+  nativeBuildInputs = [ perl ];
 
   preBuild = "mkdir -p $out";
   makeFlags = [ "prefix=$(out)" ];
