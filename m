From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] buildah: drop GIT_COMMIT
Date: Wed, 17 Aug 2022 05:42:19 +0000
Message-ID: <187064.patch.34d897d84564@nixpkgs.nixlore.dev>
In-Reply-To: <187064@nixpkgs.nixlore.dev>
References: <187064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187064/commits/34d897d845643ba190edb86183f0fd5cbbc7455a
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

not needed since 1.27.0
---
 pkgs/development/tools/buildah/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/buildah/default.nix b/pkgs/development/tools/buildah/default.nix
index bacbdcffc15e..a31a95671c1e 100644
--- a/pkgs/development/tools/buildah/default.nix
+++ b/pkgs/development/tools/buildah/default.nix
@@ -45,7 +45,7 @@ buildGoModule rec {
   buildPhase = ''
     runHook preBuild
     patchShebangs .
-    make bin/buildah GIT_COMMIT="unknown"
+    make bin/buildah
     make -C docs GOMD2MAN="${go-md2man}/bin/go-md2man"
     runHook postBuild
   '';
