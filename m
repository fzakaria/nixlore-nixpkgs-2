From: "Ilya Fedin" <fedin-ilja2010@ya.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] build-fhs-userenv-bubblewrap: symlink share directory when there's no need to merge
Date: Sat, 19 Mar 2022 06:14:25 +0000
Message-ID: <164825.patch.0f488afad28f@nixpkgs.nixlore.dev>
In-Reply-To: <164825@nixpkgs.nixlore.dev>
References: <164825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164825/commits/0f488afad28f057ce3caf771b21f379d1dcd00bb
X-GitHub-Login: ilya-fedin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's no need to copy files if the directory won't be merged with multilib one leading to unnecessary increase of closure size
---
 pkgs/build-support/build-fhs-userenv-bubblewrap/env.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/build-support/build-fhs-userenv-bubblewrap/env.nix b/pkgs/build-support/build-fhs-userenv-bubblewrap/env.nix
index d0f88df44537..7d45e954d9ea 100644
--- a/pkgs/build-support/build-fhs-userenv-bubblewrap/env.nix
+++ b/pkgs/build-support/build-fhs-userenv-bubblewrap/env.nix
@@ -172,7 +172,7 @@ let
         chmod -R 755 share
         cp -rLTf ${staticUsrProfileTarget}/share share
       else
-        cp -rLf ${staticUsrProfileTarget}/share share
+        cp -rsHf ${staticUsrProfileTarget}/share share
       fi
     fi
     for i in bin sbin include; do
