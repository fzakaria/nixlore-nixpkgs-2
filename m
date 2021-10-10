From: "Timur Demin" <me@tdem.in>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] releaseTools.debBuild: fix invocation
Date: Sun, 10 Oct 2021 17:17:43 +0000
Message-ID: <141198.patch.1c9afc5a8830@nixpkgs.nixlore.dev>
In-Reply-To: <141198@nixpkgs.nixlore.dev>
References: <141198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141198/commits/1c9afc5a883065552190b7bae6ae04b6abfe0312
X-GitHub-Login: tdemin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Somewhere after #110628, which replaced stdenv.lib with lib, up to
bug #134572, lib got removed from the argument list, breaking any
invocations of debBuild. This adds it back.
---
 pkgs/build-support/release/debian-build.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/build-support/release/debian-build.nix b/pkgs/build-support/release/debian-build.nix
index bd54401e2356..9104bf2dce5c 100644
--- a/pkgs/build-support/release/debian-build.nix
+++ b/pkgs/build-support/release/debian-build.nix
@@ -3,7 +3,7 @@
 
 { name ? "debian-build"
 , diskImage
-, src, stdenv, vmTools, checkinstall
+, src, lib, stdenv, vmTools, checkinstall
 , fsTranslation ? false
 , # Features provided by this package.
   debProvides ? []
