From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] lib/meta.nix: make availableOn work when meta.platforms is missing
Date: Sun, 01 Jan 2023 23:57:30 +0000
Message-ID: <208686.patch.2df2202933d1@nixpkgs.nixlore.dev>
In-Reply-To: <208686@nixpkgs.nixlore.dev>
References: <208686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208686/commits/2df2202933d1913c290804ea1fa25f4ce2bca79c
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently, `lib.meta.availableOn` will fail for packages which omit
`meta.platforms` (e.g. `djbdns`).  This commit avoids that failure.
---
 lib/meta.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/lib/meta.nix b/lib/meta.nix
index 74b94211552b..76c6c8d23f1b 100644
--- a/lib/meta.nix
+++ b/lib/meta.nix
@@ -97,7 +97,7 @@ rec {
        2. None of `meta.badPlatforms` pattern matches the given platform.
   */
   availableOn = platform: pkg:
-    lib.any (platformMatch platform) pkg.meta.platforms &&
+    ((!pkg?meta.platforms) || lib.any (platformMatch platform) pkg.meta.platforms) &&
     lib.all (elem: !platformMatch platform elem) (pkg.meta.badPlatforms or []);
 
   /* Get the corresponding attribute in lib.licenses
