From: "Zhaofeng Li" <hello@zhaofeng.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] hermit: Fix build
Date: Thu, 08 Sep 2022 20:57:21 +0000
Message-ID: <190386.patch.7df746316d7a@nixpkgs.nixlore.dev>
In-Reply-To: <190386@nixpkgs.nixlore.dev>
References: <190386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190386/commits/7df746316d7ad615811a558169478c55b227e536
X-GitHub-Login: zhaofengli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fallout from #173430.
---
 pkgs/data/fonts/hermit/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/data/fonts/hermit/default.nix b/pkgs/data/fonts/hermit/default.nix
index 3ff5dd368292..999a8995b46e 100644
--- a/pkgs/data/fonts/hermit/default.nix
+++ b/pkgs/data/fonts/hermit/default.nix
@@ -8,9 +8,12 @@ in fetchzip rec {
 
   url = "https://pcaro.es/d/otf-${name}.tar.gz";
 
+  stripRoot = false;
   postFetch = ''
-    tar xf $downloadedFile
-    install -m444 -Dt $out/share/fonts/opentype *.otf
+    install -m444 -Dt $out/share/fonts/opentype $out/*.otf
+    shopt -s extglob dotglob
+    rm -rf $out/!(share)
+    shopt -u extglob dotglob
   '';
   sha256 = "127hnpxicqya7v1wmzxxqafq3aj1n33i4j5ncflbw6gj5g3bizwl";
 
