From: "Hamish Mackenzie" <Hamish.K.Mackenzie@googlemail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] OpenJDK: Fix incorrect version for macOS aarch64
Date: Tue, 07 Dec 2021 22:46:36 +0000
Message-ID: <149468.patch.444fb0b5ec00@nixpkgs.nixlore.dev>
In-Reply-To: <149468@nixpkgs.nixlore.dev>
References: <149468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149468/commits/444fb0b5ec00236c6a3759b23ddf15ed6241a234
X-GitHub-Login: hamishmack
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like using `17.30.19` for `aarch64-darwin` is wrong.

There is currently no `17.30.19` in https://cdn.azul.com/zulu/bin/

The sha256 seems to match the `17.30.15` macOS aarch64 file.

My guess is that either:
* there was a version `17.30.19` with the same hash that was removed.
* the `.30.19` for `aarch64` was copied over from `16.nix` (there is a `16.30.19`), the
  `sha256` was calculated using the `17.30.15` (perhaps with `nix-prefetch-git`) and
  the file did not need to be downloaded when testing since it was already in the store.
---
 pkgs/development/compilers/openjdk/darwin/17.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/openjdk/darwin/17.nix b/pkgs/development/compilers/openjdk/darwin/17.nix
index 813702a2fbfd..98e6fc6216e2 100644
--- a/pkgs/development/compilers/openjdk/darwin/17.nix
+++ b/pkgs/development/compilers/openjdk/darwin/17.nix
@@ -12,7 +12,7 @@ let
 
     aarch64-darwin = {
       arch = "aarch64";
-      zuluVersion = "17.30.19";
+      zuluVersion = "17.30.15";
       jdkVersion = "17.0.1";
       sha256 = "sha256-zhBCXOnO/fsj6+q+vAlEz7QVMRFKLVvYnjwZzFz6mRM=";
     };
