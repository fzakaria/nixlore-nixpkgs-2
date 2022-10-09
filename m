From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] lib/meta(availableOn): handle missing meta and empty meta.platform
Date: Sun, 09 Oct 2022 22:28:30 +0000
Message-ID: <195294.patch.4067ac3eaae5@nixpkgs.nixlore.dev>
In-Reply-To: <195294@nixpkgs.nixlore.dev>
References: <195294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195294/commits/4067ac3eaae594a5e9bed9b2a2307402363093a3
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/meta.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/lib/meta.nix b/lib/meta.nix
index 74b94211552b..955fee0e8278 100644
--- a/lib/meta.nix
+++ b/lib/meta.nix
@@ -92,12 +92,15 @@ rec {
 
      A package is available on a platform if both
 
-       1. One of `meta.platforms` pattern matches the given platform.
+       1. One of `meta.platforms` pattern matches the given
+          platform, or `meta.platforms` is not present.
 
        2. None of `meta.badPlatforms` pattern matches the given platform.
   */
   availableOn = platform: pkg:
-    lib.any (platformMatch platform) pkg.meta.platforms &&
+    if !(pkg?meta) then true else
+    (!(pkg.meta ? platforms) ||
+      lib.any (platformMatch platform) pkg.meta.platforms) &&
     lib.all (elem: !platformMatch platform elem) (pkg.meta.badPlatforms or []);
 
   /* Get the corresponding attribute in lib.licenses
