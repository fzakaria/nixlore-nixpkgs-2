From: "Pavol Rusnak" <pavol@rusnak.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "releaseTools.debBuild: remove double lib in args"
Date: Sun, 10 Oct 2021 17:12:59 +0000
Message-ID: <141197.patch.132a73f0dae6@nixpkgs.nixlore.dev>
In-Reply-To: <141197@nixpkgs.nixlore.dev>
References: <141197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141197/commits/132a73f0dae64a49d0e4b3fd8e85079687b012c7
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 56dc6a7f0870ed543f4cc19a6193072588f47818.

Fixes https://github.com/NixOS/nixpkgs/issues/134572
---
 pkgs/build-support/release/debian-build.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/build-support/release/debian-build.nix b/pkgs/build-support/release/debian-build.nix
index bd54401e2356..2ab9ebb85f8d 100644
--- a/pkgs/build-support/release/debian-build.nix
+++ b/pkgs/build-support/release/debian-build.nix
@@ -2,6 +2,7 @@
 # that contains a Debian-like (i.e. dpkg-based) OS.
 
 { name ? "debian-build"
+, lib
 , diskImage
 , src, stdenv, vmTools, checkinstall
 , fsTranslation ? false
