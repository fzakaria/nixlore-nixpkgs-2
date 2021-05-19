From: "Arthur Gautier" <baloo@superbaloo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ruby: improve reproducibility of gem builds
Date: Wed, 19 May 2021 21:21:06 +0000
Message-ID: <123732.patch.44d976907019@nixpkgs.nixlore.dev>
In-Reply-To: <123732@nixpkgs.nixlore.dev>
References: <123732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123732/commits/44d9769070193841bc56c49f66ad98390e1881e1
X-GitHub-Login: baloo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

By default, the gem build will leave a path like:
  lib/ruby/gems/2.7.0/gems/racc-1.5.2/ext/racc/cparse/.gem.20210503-6-csuqdb

putting the build date in the output hurts the build reproducibility
efforts

see #123718

Signed-off-by: Arthur Gautier <baloo@superbaloo.net>
---
 pkgs/development/ruby-modules/gem/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/ruby-modules/gem/default.nix b/pkgs/development/ruby-modules/gem/default.nix
index c8dba5142082..8146744e9fdd 100644
--- a/pkgs/development/ruby-modules/gem/default.nix
+++ b/pkgs/development/ruby-modules/gem/default.nix
@@ -218,7 +218,7 @@ stdenv.mkDerivation ((builtins.removeAttrs attrs ["source"]) // {
     # looks like useless files which break build repeatability and consume space
     pushd $out/${ruby.gemPath}
     find doc/ -iname created.rid -delete -print
-    find gems/*/ext/ extensions/ \( -iname Makefile -o -iname mkmf.log -o -iname gem_make.out \) -delete -print
+    find gems/*/ext/ extensions/ \( -iname Makefile -o -iname mkmf.log -o -iname gem_make.out -o \( -type d -regex '.*/.gem\.[0-9]+-.*' \) \) -delete -print
     ${if keepGemCache then "" else "rm -fvr cache"}
     popd
 
