From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libarchive: disable test_write_disk_hardlink test
Date: Mon, 25 Apr 2022 19:37:19 +0000
Message-ID: <170310.patch.59ddb2c495d6@nixpkgs.nixlore.dev>
In-Reply-To: <170310@nixpkgs.nixlore.dev>
References: <170310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170310/commits/59ddb2c495d6e827b880f65759edf8e00e41f110
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fails on darwin hydra
---
 pkgs/development/libraries/libarchive/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/libraries/libarchive/default.nix b/pkgs/development/libraries/libarchive/default.nix
index aabb471d9e3d..76e5a32316d8 100644
--- a/pkgs/development/libraries/libarchive/default.nix
+++ b/pkgs/development/libraries/libarchive/default.nix
@@ -45,6 +45,8 @@ stdenv.mkDerivation rec {
       'test_write_disk_perms'
       # can't be sure builder will have sparse-capable fs
       'test_sparse_basic'
+      # can't even be sure builder will have hardlink-capable fs
+      'test_write_disk_hardlink'
     )
 
     for test_name in "''${skip_tests[@]}" ; do
