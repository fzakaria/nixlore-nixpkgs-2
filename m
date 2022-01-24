From: "Patrick Hilhorst" <git@hilhorst.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/12] trivial-builders/testGraphical: set name
Date: Mon, 24 Jan 2022 21:38:22 +0000
Message-ID: <156613.patch.70d1e7c699e2@nixpkgs.nixlore.dev>
In-Reply-To: <156613@nixpkgs.nixlore.dev>
References: <156613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156613/commits/70d1e7c699e2f5a8aabb5dafd72b8b3b3553db32
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/trivial-builders.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/build-support/trivial-builders.nix b/pkgs/build-support/trivial-builders.nix
index dc815f7f3a8b..dc5a2394b95e 100644
--- a/pkgs/build-support/trivial-builders.nix
+++ b/pkgs/build-support/trivial-builders.nix
@@ -820,6 +820,8 @@ rec {
     , command ? "${package.meta.mainProgram or package.pname or package.name}"
     , expectedText ? "File" # Very very common in menu bars.
     }: import ../../nixos/tests/make-test-python.nix ({ pkgs, ... }: {
+      name = "${package.name}-test-graphical";
+
       machine = { ... }: {
         imports = [ ../../nixos/tests/common/wayland-cage.nix ];
         environment.systemPackages = [ package ];
