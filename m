From: "marius david" <mariusdavid@laposte.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/24] buildHaxeLib: use native neko and haxe
Date: Thu, 10 Mar 2022 17:34:19 +0000
Message-ID: <163583.patch.87c61248de9c@nixpkgs.nixlore.dev>
In-Reply-To: <163583@nixpkgs.nixlore.dev>
References: <163583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163583/commits/87c61248de9c0d51d76c1b217195ead0bbeea309
X-GitHub-Login: marius851000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/haxe-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/haxe-packages.nix b/pkgs/top-level/haxe-packages.nix
index 692273404e51..be3189c60273 100644
--- a/pkgs/top-level/haxe-packages.nix
+++ b/pkgs/top-level/haxe-packages.nix
@@ -29,7 +29,7 @@ let
     stdenv.mkDerivation (attrs // {
       name = "${libname}-${version}";
 
-      buildInputs = (attrs.buildInputs or [ ]) ++ [ haxe neko ]; # for setup-hook.sh to work
+      nativeBuildInputs = (attrs.nativeBuildInputs or [ ]) ++ [ haxe neko ]; # for setup-hook.sh to work
       src = attrs.src or (fetchzip rec {
         name = "${libname}-${version}";
         url = "http://lib.haxe.org/files/3.0/${withCommas name}.zip";
