From: "Zaripov Kamil" <zaripov-kamil@yandex-team.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qt: bump qt5 to qt515 on darwin
Date: Sun, 14 Aug 2022 09:21:09 +0000
Message-ID: <186602.patch.ed57a985be54@nixpkgs.nixlore.dev>
In-Reply-To: <186602@nixpkgs.nixlore.dev>
References: <186602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186602/commits/ed57a985be54a204eeb9aeb7b78bd6453cd3fb85
X-GitHub-Login: tanshihaj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ee1953c6d666..1c382c6f34fe 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -20858,9 +20858,8 @@ with pkgs;
     qt5 = qt515;
   });
 
-  # TODO bump to 5.15 on darwin once it's not broken; see #125548
-  qt5 =        if stdenv.hostPlatform.isDarwin then qt514 else qt515;
-  libsForQt5 = if stdenv.hostPlatform.isDarwin then libsForQt514 else libsForQt515;
+  qt5 =        qt515;
+  libsForQt5 = libsForQt515;
 
   # plasma5Packages maps to the Qt5 packages set that is used to build the plasma5 desktop
   plasma5Packages = libsForQt515;
