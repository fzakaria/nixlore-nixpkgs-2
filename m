From: "Jesse Haber-Kucharsky" <jesse@haber-kucharsky.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocaml: Export mkOcamlPackages again
Date: Tue, 22 Sep 2020 14:31:22 +0000
Message-ID: <98472.patch.2b7200ac028b@nixpkgs.nixlore.dev>
In-Reply-To: <98472@nixpkgs.nixlore.dev>
References: <98472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98472/commits/2b7200ac028bda9c871c010833e93579fc86bf95
X-GitHub-Login: hakuch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

0a6ec885aa176c7d2c718f8df7e4248cf6e279b4 exported `mkOcamlpackages`,
which is useful for instantiating all OCaml packages with a different
version of the OCaml compiler (for example, one with flambda enabled).

9211bcc7eaf9a0ba25e55eae6a5dad8bab3029ab undid this change, perhaps
unintentionally, as part of other refactoring.
---
 pkgs/top-level/ocaml-packages.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index 9ea32ed8e9e2..dca515cb50c0 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -1224,6 +1224,7 @@ let
 
 in let inherit (pkgs) callPackage; in rec
 {
+  inherit mkOcamlPackages;
 
   ocamlPackages_4_00_1 = mkOcamlPackages (callPackage ../development/compilers/ocaml/4.00.1.nix { });
 
