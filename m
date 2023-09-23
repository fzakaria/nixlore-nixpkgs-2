From: "Thomas Gerbet" <thomas@gerbet.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] erofs-utils: disable running/building on darwin
Date: Sat, 23 Sep 2023 17:31:14 +0000
Message-ID: <256937.patch.70ca0bd6397b@nixpkgs.nixlore.dev>
In-Reply-To: <256937@nixpkgs.nixlore.dev>
References: <256937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256937/commits/70ca0bd6397b447568098cd6faca12ea3b5b0e5e
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/filesystems/erofs-utils/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/filesystems/erofs-utils/default.nix b/pkgs/tools/filesystems/erofs-utils/default.nix
index 163439c903ed..66e5440c1160 100644
--- a/pkgs/tools/filesystems/erofs-utils/default.nix
+++ b/pkgs/tools/filesystems/erofs-utils/default.nix
@@ -23,6 +23,6 @@ stdenv.mkDerivation rec {
     description = "Userspace utilities for linux-erofs file system";
     license = with licenses; [ gpl2Plus ];
     maintainers = with maintainers; [ ehmry nikstur ];
-    platforms = platforms.unix;
+    platforms = platforms.linux;
   };
 }
