From: "zendo" <linzway@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] Revert "f2: init at 1.8.0"
Date: Sat, 16 Apr 2022 14:20:49 +0000
Message-ID: <168927.patch.2bd334545c76@nixpkgs.nixlore.dev>
In-Reply-To: <168927@nixpkgs.nixlore.dev>
References: <168927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168927/commits/2bd334545c76d4b427b211c3140f38f3ca4da95b
X-GitHub-Login: zendo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 13cfdda67d135518e385030db101b0b9c938b96a.
---
 pkgs/tools/misc/f2/default.nix  | 27 ---------------------------
 pkgs/top-level/all-packages.nix |  2 --
 2 files changed, 29 deletions(-)
 delete mode 100644 pkgs/tools/misc/f2/default.nix

diff --git a/pkgs/tools/misc/f2/default.nix b/pkgs/tools/misc/f2/default.nix
deleted file mode 100644
index 943ce72cc6ce..000000000000
--- a/pkgs/tools/misc/f2/default.nix
+++ /dev/null
@@ -1,27 +0,0 @@
-{ lib, fetchFromGitHub, buildGoModule }:
-
-buildGoModule rec {
-  pname = "f2";
-  version = "1.8.0";
-
-  src = fetchFromGitHub {
-    owner = "ayoisaiah";
-    repo = "f2";
-    rev = "v${version}";
-    sha256 = "sha256-bNcPzvjVBH7x60kNjlUILiQGG3GDmqIB5T2WP3+nZ+s=";
-  };
-
-  vendorSha256 = "sha256-Cahqk+7jDMUtZq0zhBll1Tfryu2zSPBN7JKscV38360=";
-
-  ldflags = [ "-s" "-w" "-X=main.Version=${version}" ];
-
-  # has no tests
-  doCheck = false;
-
-  meta = with lib; {
-    description = "Command-line batch renaming tool";
-    homepage = "https://github.com/ayoisaiah/f2";
-    license = licenses.mit;
-    maintainers = with maintainers; [ zendo ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ca24412891b8..6c32beff166e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3127,8 +3127,6 @@ with pkgs;
 
   extrude = callPackage ../tools/security/extrude { };
 
-  f2 = callPackage ../tools/misc/f2 { };
-
   f3 = callPackage ../tools/filesystems/f3 { };
 
   f3d = callPackage ../applications/graphics/f3d {
