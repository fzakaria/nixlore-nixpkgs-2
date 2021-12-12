From: "AndersonTorres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] meson 0.60: Fix more-env-vars.patch
Date: Sun, 12 Dec 2021 22:48:07 +0000
Message-ID: <150486.patch.c401c98393d3@nixpkgs.nixlore.dev>
In-Reply-To: <150486@nixpkgs.nixlore.dev>
References: <150486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150486/commits/c401c98393d3ca0ce29ad09b7b9ba11b3856e825
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Concatenation of lists in Python is done by the `+` operator.
---
 .../tools/build-managers/meson/0.60/more-env-vars.patch         | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/build-managers/meson/0.60/more-env-vars.patch b/pkgs/development/tools/build-managers/meson/0.60/more-env-vars.patch
index 5628f1b27e4a..e4ad43550423 100644
--- a/pkgs/development/tools/build-managers/meson/0.60/more-env-vars.patch
+++ b/pkgs/development/tools/build-managers/meson/0.60/more-env-vars.patch
@@ -6,7 +6,7 @@ diff -Naur meson-0.60.2-old/mesonbuild/environment.py meson-0.60.2-new/mesonbuil
          # allows native builds to never need to worry about the 'BUILD_*'
          # ones.
 -        ([var_name + '_FOR_BUILD'] if is_cross else [var_name]),
-+        [var_name + '_FOR_BUILD'] ++ ([] if is_cross else [var_name]),
++        [var_name + '_FOR_BUILD'] + ([] if is_cross else [var_name]),
          # Always just the unprefixed host versions
          [var_name]
      )[for_machine]
