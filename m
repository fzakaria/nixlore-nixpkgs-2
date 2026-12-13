From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] ocamlPackages.core_unix: add bash for the corebuild and coretop shebangs
Date: Sun, 13 Dec 2026 20:38:29 +0000
Message-ID: <602013.patch.77177c33edb9@nixpkgs.nixlore.dev>
In-Reply-To: <602013@nixpkgs.nixlore.dev>
References: <602013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602013/commits/77177c33edb9cc18ffb5d6db364f3be9854f54e5
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/janestreet/0.17.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/ocaml-modules/janestreet/0.17.nix b/pkgs/development/ocaml-modules/janestreet/0.17.nix
index b5a5e9b60231..0d322f5043bd 100644
--- a/pkgs/development/ocaml-modules/janestreet/0.17.nix
+++ b/pkgs/development/ocaml-modules/janestreet/0.17.nix
@@ -519,7 +519,12 @@ with self;
     version = "0.17.1";
     hash = "sha256-xJoBW6TBBnzR5n38E5LHBFYO2CRIsME7OTdEZKn8EqU=";
     meta.description = "Unix-specific portions of Core";
-    buildInputs = [ jst-config ];
+    # Providing bash here also lets patchShebangs fix the shebangs of
+    # bin/corebuild and bin/coretop.
+    buildInputs = [
+      jst-config
+      bash
+    ];
     propagatedBuildInputs = [
       core_kernel
       expect_test_helpers_core
