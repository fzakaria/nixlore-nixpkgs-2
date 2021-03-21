From: "midchildan" <git@midchildan.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] rclone: build with 'cmount' support
Date: Sun, 21 Mar 2021 14:03:06 +0000
Message-ID: <117119.patch.ee875a388fee@nixpkgs.nixlore.dev>
In-Reply-To: <117119@nixpkgs.nixlore.dev>
References: <117119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117119/commits/ee875a388fee2328477b4d833e36394b6c14cef2
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

'rclone cmount' provides the same functionality as 'rclone mount'. They
both provide FUSE integration, but 'cmount' is backed by libfuse while
'mount' is backed by a pure go reimplementation of libfuse.

'cmount' support is required for continued support for FUSE on macOS
because the traditional 'rclone mount' is no longer supported for
macOS[1]. Although 'rclone mount' would work on macOS with recent
versions of rclone, it's aliased to 'rclone cmount'.

This change is not strictly required for Linux, but it still has its
merits. According to the upstream maintainer, the libfuse implementation
is "a bit more compatible and reliable"[2] than the go implementation.
Taking this into account, I've also enabled 'cmount' support on Linux by
default.

[1]: https://github.com/rclone/rclone/issues/4393
[2]: https://github.com/restic/restic/issues/3096#issuecomment-727215997
---
 .../applications/networking/sync/rclone/default.nix | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/networking/sync/rclone/default.nix b/pkgs/applications/networking/sync/rclone/default.nix
index 58f9745454a5..86d347cda312 100644
--- a/pkgs/applications/networking/sync/rclone/default.nix
+++ b/pkgs/applications/networking/sync/rclone/default.nix
@@ -1,4 +1,7 @@
-{ lib, stdenv, buildGoModule, fetchFromGitHub, buildPackages, installShellFiles }:
+{ lib, stdenv, buildGoModule, fetchFromGitHub, buildPackages, installShellFiles
+, makeWrapper
+, enableCmount ? true, fuse, macfuse-stubs
+}:
 
 buildGoModule rec {
   pname = "rclone";
@@ -17,9 +20,11 @@ buildGoModule rec {
 
   outputs = [ "out" "man" ];
 
-  nativeBuildInputs = [ installShellFiles ];
+  buildInputs = lib.optional enableCmount (if stdenv.isDarwin then macfuse-stubs else fuse);
+  nativeBuildInputs = [ installShellFiles makeWrapper ];
 
-  buildFlagsArray = [ "-ldflags=-s -w -X github.com/rclone/rclone/fs.Version=${version}" ];
+  buildFlagsArray = lib.optional enableCmount "-tags=cmount"
+    ++ [ "-ldflags=-s -w -X github.com/rclone/rclone/fs.Version=${version}" ];
 
   postInstall =
     let
@@ -34,6 +39,8 @@ buildGoModule rec {
         ${rcloneBin}/bin/rclone genautocomplete $shell rclone.$shell
         installShellCompletion rclone.$shell
       done
+    '' + lib.optionalString (enableCmount && !stdenv.isDarwin) ''
+      wrapProgram $out/bin/rclone --prefix LD_LIBRARY_PATH : "${fuse}/lib"
     '';
 
   meta = with lib; {
