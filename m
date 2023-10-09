From: "Tim Windelschmidt" <tim@monogon.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dockerTools: create /tmp in rootLayer
Date: Mon, 09 Oct 2023 20:17:04 +0000
Message-ID: <260063.patch.19c5b4307d2b@nixpkgs.nixlore.dev>
In-Reply-To: <260063@nixpkgs.nixlore.dev>
References: <260063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260063/commits/19c5b4307d2b21511e625b2032ae3356679ded17
X-GitHub-Login: fionera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/docker/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/build-support/docker/default.nix b/pkgs/build-support/docker/default.nix
index 1ac0a69f7451..70fd3635b745 100644
--- a/pkgs/build-support/docker/default.nix
+++ b/pkgs/build-support/docker/default.nix
@@ -446,7 +446,7 @@ rec {
       '';
 
       postMount = ''
-        mkdir -p mnt/{dev,proc,sys} mnt${storeDir}
+        mkdir -p mnt/{dev,proc,sys,tmp} mnt${storeDir}
 
         # Mount /dev, /sys and the nix store as shared folders.
         mount --rbind /dev mnt/dev
