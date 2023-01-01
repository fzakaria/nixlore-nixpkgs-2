From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib/meta.nix: make availableOn work when meta.platforms is missing
Date: Sun, 01 Jan 2023 23:59:22 +0000
Message-ID: <208687.patch.bc4584e0bbb0@nixpkgs.nixlore.dev>
In-Reply-To: <208687@nixpkgs.nixlore.dev>
References: <208687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208687/commits/bc4584e0bbb061e4cd6be10c890a68097265189e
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
