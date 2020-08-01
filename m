From: "Michael Eden" <themichaeleden@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/9] fhs-userenv-bubblewrap: bind mount host's devfs
Date: Sat, 01 Aug 2020 12:21:56 +0000
Message-ID: <94442.patch.8c91b3c5b76c@nixpkgs.nixlore.dev>
In-Reply-To: <94442@nixpkgs.nixlore.dev>
References: <94442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94442/commits/8c91b3c5b76ca54e23ab2af29ae2546381155f7b
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Allows us to talk to devices
---
 pkgs/build-support/build-fhs-userenv-bubblewrap/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/build-support/build-fhs-userenv-bubblewrap/default.nix b/pkgs/build-support/build-fhs-userenv-bubblewrap/default.nix
index 77958767c97d..267a0865f99f 100644
--- a/pkgs/build-support/build-fhs-userenv-bubblewrap/default.nix
+++ b/pkgs/build-support/build-fhs-userenv-bubblewrap/default.nix
@@ -88,7 +88,7 @@ let
     done
 
     exec ${bubblewrap}/bin/bwrap \
-      --dev /dev \
+      --dev-bind /dev /dev \
       --proc /proc \
       --chdir "$(pwd)" \
       --unshare-all \
