From: "Yureka" <yuka@yuka.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] mixRelease: create a predictable default cookie
Date: Fri, 06 May 2022 19:38:59 +0000
Message-ID: <171853.patch.f6753ca2c8a1@nixpkgs.nixlore.dev>
In-Reply-To: <171853@nixpkgs.nixlore.dev>
References: <171853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171853/commits/f6753ca2c8a1602b2749b033952196a866bbc3f4
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/beam-modules/mix-release.nix | 6 +-----
 1 file changed, 1 insertion(+), 5 deletions(-)

diff --git a/pkgs/development/beam-modules/mix-release.nix b/pkgs/development/beam-modules/mix-release.nix
index 0b7229a21b5a..d5ec77519232 100644
--- a/pkgs/development/beam-modules/mix-release.nix
+++ b/pkgs/development/beam-modules/mix-release.nix
@@ -95,12 +95,8 @@ stdenv.mkDerivation (overridable // {
     if [ -e "$out/bin/${pname}.bat" ]; then # absent in special cases, i.e. elixir-ls
       rm "$out/bin/${pname}.bat" # windows file
     fi
-    # contains secrets and should not be in the nix store
-    # TODO document how to handle RELEASE_COOKIE
-    # secrets should not be in the nix store.
-    # This is only used for connecting multiple nodes
     if [ -e $out/releases/COOKIE ]; then # absent in special cases, i.e. elixir-ls
-      rm $out/releases/COOKIE
+      echo "NIXOS-$pname-$version" > $out/releases/COOKIE
     fi
     # removing unused erlang reference from resulting derivation to reduce
     # closure size
