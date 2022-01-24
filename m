From: "Patrick Hilhorst" <git@hilhorst.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/12] testers.testGraphical: fix after move
Date: Mon, 24 Jan 2022 21:38:25 +0000
Message-ID: <156613.patch.6b2e76915c17@nixpkgs.nixlore.dev>
In-Reply-To: <156613@nixpkgs.nixlore.dev>
References: <156613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156613/commits/6b2e76915c17a76d5266e9e9b9f0c850fe31ba8a
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/testers/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/build-support/testers/default.nix b/pkgs/build-support/testers/default.nix
index 07895aa33a52..4486933795e1 100644
--- a/pkgs/build-support/testers/default.nix
+++ b/pkgs/build-support/testers/default.nix
@@ -20,11 +20,11 @@
     { package
     , command ? "${package.meta.mainProgram or package.pname or package.name}"
     , expectedText ? "File" # Very very common in menu bars.
-    }: nixosTest ({ pkgs, ... }: {
+    }: pkgs.nixosTest ({ pkgs, ... }: {
       name = "${package.name}-test-graphical";
 
-      machine = { ... }: {
-        imports = [ ../../nixos/tests/common/wayland-cage.nix ];
+      nodes.machine = { ... }: {
+        imports = [ ../../../nixos/tests/common/wayland-cage.nix ];
         environment.systemPackages = [ package ];
         services.cage.program = "${package}/bin/${command}";
       };
