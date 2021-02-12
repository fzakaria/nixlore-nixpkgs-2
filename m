From: "adisbladis" <adisbladis@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] nixopsUnstable: Remove old unstable expression
Date: Fri, 12 Feb 2021 16:02:27 +0000
Message-ID: <112916.patch.e15f24ccdddf@nixpkgs.nixlore.dev>
In-Reply-To: <112916@nixpkgs.nixlore.dev>
References: <112916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112916/commits/e15f24ccdddfe05236eb10f1edc9c37a9f7a4b68
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit c200428600683285d199974fe76f36460e9ccbca)
---
 pkgs/tools/package-management/nixops/unstable.nix | 13 -------------
 1 file changed, 13 deletions(-)
 delete mode 100644 pkgs/tools/package-management/nixops/unstable.nix

diff --git a/pkgs/tools/package-management/nixops/unstable.nix b/pkgs/tools/package-management/nixops/unstable.nix
deleted file mode 100644
index 94975807dea6..000000000000
--- a/pkgs/tools/package-management/nixops/unstable.nix
+++ /dev/null
@@ -1,13 +0,0 @@
-{ callPackage, fetchurl }:
-
-# To upgrade pick the hydra job of the nixops revision that you want to upgrade
-# to from: https://hydra.nixos.org/job/nixops/master/tarball
-# Then copy the URL to the tarball.
-
-callPackage ./generic.nix (rec {
-  version = "1.7pre2764_932bf43";
-  src = fetchurl {
-    url = "https://hydra.nixos.org/build/92372343/download/2/nixops-${version}.tar.bz2";
-    sha256 = "f35bf81bf2805473ea54248d0ee92d163d00a1992f3f75d17e8cf430db1f9919";
-  };
-})
