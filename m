From: "Francesco Gazzetta" <fgaz@fgaz.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers/build: skip packages without meta
Date: Wed, 09 Sep 2020 07:57:14 +0000
Message-ID: <97514.patch.b4496d4095b2@nixpkgs.nixlore.dev>
In-Reply-To: <97514@nixpkgs.nixlore.dev>
References: <97514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97514/commits/b4496d4095b2defbc257fc1d26dafbf05291b768
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some packages do not have a meta attribute, and made the script crash.
---
 maintainers/scripts/build.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/maintainers/scripts/build.nix b/maintainers/scripts/build.nix
index c70993cf138c..9b2bf00c803a 100644
--- a/maintainers/scripts/build.nix
+++ b/maintainers/scripts/build.nix
@@ -30,7 +30,7 @@ in
 packagesWith
   (name: pkg:
     (
-      if builtins.hasAttr "maintainers" pkg.meta
+      if builtins.hasAttr "meta" pkg && builtins.hasAttr "maintainers" pkg.meta
       then (
         if builtins.isList pkg.meta.maintainers
         then builtins.elem maintainer_ pkg.meta.maintainers
