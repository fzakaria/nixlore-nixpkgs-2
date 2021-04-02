From: "sternenseemann" <0rpkxez4ksa01gb3typccl0i@systemli.org>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_nixos/tests/pomerium:_stdenv.lib_=E2=86=92_lib?=
Date: Fri, 02 Apr 2021 18:54:51 +0000
Message-ID: <118349.patch.ef13dc6637cb@nixpkgs.nixlore.dev>
In-Reply-To: <118349@nixpkgs.nixlore.dev>
References: <118349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118349/commits/ef13dc6637cbe329257770d9f72f0f96c84f6de7
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just to be safe doesn't seem to have broken any evaluation checks so far.
---
 nixos/tests/pomerium.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/tests/pomerium.nix b/nixos/tests/pomerium.nix
index 933614bb7d8a..531b6212711f 100644
--- a/nixos/tests/pomerium.nix
+++ b/nixos/tests/pomerium.nix
@@ -1,6 +1,6 @@
-import ./make-test-python.nix ({ pkgs, ... }: {
+import ./make-test-python.nix ({ pkgs, lib, ... }: {
   name = "pomerium";
-  meta = with pkgs.stdenv.lib.maintainers; {
+  meta = with lib.maintainers; {
     maintainers = [ lukegb ];
   };
 
