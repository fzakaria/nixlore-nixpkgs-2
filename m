From: "Josh Hoffer" <jhoffer@sansorgan.es>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/15] Revert "meson 0.60: Fix more-env-vars.patch"
Date: Fri, 05 Nov 2021 18:49:58 +0000
Message-ID: <144779.patch.d8cce54078a5@nixpkgs.nixlore.dev>
In-Reply-To: <144779@nixpkgs.nixlore.dev>
References: <144779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144779/commits/d8cce54078a560bd2bc2ef4ec6e3b605378b49fc
X-GitHub-Login: Princemachiavelli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit c401c98393d3ca0ce29ad09b7b9ba11b3856e825.
---
 .../tools/build-managers/meson/0.60/more-env-vars.patch         | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/build-managers/meson/0.60/more-env-vars.patch b/pkgs/development/tools/build-managers/meson/0.60/more-env-vars.patch
index e4ad43550423..5628f1b27e4a 100644
--- a/pkgs/development/tools/build-managers/meson/0.60/more-env-vars.patch
+++ b/pkgs/development/tools/build-managers/meson/0.60/more-env-vars.patch
@@ -6,7 +6,7 @@ diff -Naur meson-0.60.2-old/mesonbuild/environment.py meson-0.60.2-new/mesonbuil
          # allows native builds to never need to worry about the 'BUILD_*'
          # ones.
 -        ([var_name + '_FOR_BUILD'] if is_cross else [var_name]),
-+        [var_name + '_FOR_BUILD'] + ([] if is_cross else [var_name]),
++        [var_name + '_FOR_BUILD'] ++ ([] if is_cross else [var_name]),
          # Always just the unprefixed host versions
          [var_name]
      )[for_machine]
