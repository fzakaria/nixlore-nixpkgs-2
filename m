From: "superherointj" <5861043+superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 085/100] Revert "abi-dumper: fix cross compilation"
Date: Mon, 05 Sep 2022 06:39:25 +0000
Message-ID: <189813.patch.e0ef43b879a9@nixpkgs.nixlore.dev>
In-Reply-To: <189813@nixpkgs.nixlore.dev>
References: <189813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189813/commits/e0ef43b879a9c2e3d80ec92d60bfad34cceb9ab3
X-GitHub-Login: PhilippWoelfel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/misc/abi-dumper/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/misc/abi-dumper/default.nix b/pkgs/development/tools/misc/abi-dumper/default.nix
index a5ab94ca9367..6dd2bf41ba6f 100644
--- a/pkgs/development/tools/misc/abi-dumper/default.nix
+++ b/pkgs/development/tools/misc/abi-dumper/default.nix
@@ -18,7 +18,7 @@ stdenv.mkDerivation rec {
       --replace '"ctags"' '"${ctags}/bin/ctags"'
   '';
 
-  nativeBuildInputs = [ perl ];
+  buildInputs = [ elfutils ctags perl vtable-dumper ];
 
   preBuild = "mkdir -p $out";
   makeFlags = [ "prefix=$(out)" ];
