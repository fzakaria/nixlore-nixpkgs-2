From: "Patrick Hilhorst" <git@hilhorst.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/12] trivial-builders/testGraphical: set expectedText to "File" by default
Date: Mon, 24 Jan 2022 21:38:21 +0000
Message-ID: <156613.patch.fac035e28630@nixpkgs.nixlore.dev>
In-Reply-To: <156613@nixpkgs.nixlore.dev>
References: <156613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156613/commits/fac035e28630f9f35172b9efc04df4cf0338a52e
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/trivial-builders.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/build-support/trivial-builders.nix b/pkgs/build-support/trivial-builders.nix
index f239289648ff..dc815f7f3a8b 100644
--- a/pkgs/build-support/trivial-builders.nix
+++ b/pkgs/build-support/trivial-builders.nix
@@ -818,7 +818,7 @@ rec {
   testGraphical =
     { package
     , command ? "${package.meta.mainProgram or package.pname or package.name}"
-    , expectedText ? null
+    , expectedText ? "File" # Very very common in menu bars.
     }: import ../../nixos/tests/make-test-python.nix ({ pkgs, ... }: {
       machine = { ... }: {
         imports = [ ../../nixos/tests/common/wayland-cage.nix ];
