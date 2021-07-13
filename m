From: "Mark Vainomaa" <mikroskeem@mikroskeem.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] ociTools: make output name more self explanatory
Date: Tue, 13 Jul 2021 01:04:28 +0000
Message-ID: <130061.patch.dabd0b56c6e9@nixpkgs.nixlore.dev>
In-Reply-To: <130061@nixpkgs.nixlore.dev>
References: <130061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130061/commits/dabd0b56c6e906afb19bb9fa1ff7909040672636
X-GitHub-Login: mikroskeem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

/nix/store/<hash>-join does not say much, unfortunately
---
 pkgs/build-support/oci-tools/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/build-support/oci-tools/default.nix b/pkgs/build-support/oci-tools/default.nix
index 67e081522d64..51bec3b3ad21 100644
--- a/pkgs/build-support/oci-tools/default.nix
+++ b/pkgs/build-support/oci-tools/default.nix
@@ -68,7 +68,7 @@
       }) sysMounts;
     });
   in
-    runCommand "join" {} ''
+    runCommand "oci-image" {} ''
       set -o pipefail
       mkdir -p $out/rootfs/{dev,proc,sys}
       cp ${config} $out/config.json
