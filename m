From: "Francesco Gazzetta" <fgaz@fgaz.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers/build: skip packages without meta
Date: Wed, 09 Sep 2020 16:13:39 +0000
Message-ID: <97559.patch.558d5ce485f1@nixpkgs.nixlore.dev>
In-Reply-To: <97559@nixpkgs.nixlore.dev>
References: <97559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97559/commits/558d5ce485f16ead0c8ed83bf52fa1bb50c4710e
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some packages do not have a meta attribute, and made the script crash.

(cherry picked from commit b4496d4095b2defbc257fc1d26dafbf05291b768)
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
