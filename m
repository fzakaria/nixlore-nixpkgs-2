From: "Ulrik Strid" <ulrik.strid@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.carton-lwt: Disable tests
Date: Tue, 27 Jun 2023 15:01:47 +0000
Message-ID: <240146.patch.ed7bc25c16ce@nixpkgs.nixlore.dev>
In-Reply-To: <240146@nixpkgs.nixlore.dev>
References: <240146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240146/commits/ed7bc25c16cec9fccea4bccd610bca3e0e2c72f2
X-GitHub-Login: ulrikstrid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/carton/lwt.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/ocaml-modules/carton/lwt.nix b/pkgs/development/ocaml-modules/carton/lwt.nix
index 03333deff67a..e71395e41789 100644
--- a/pkgs/development/ocaml-modules/carton/lwt.nix
+++ b/pkgs/development/ocaml-modules/carton/lwt.nix
@@ -21,7 +21,8 @@ buildDunePackage {
     bigstringaf
   ];
 
-  doCheck = true;
+  # Broken when Duff tag was mutated
+  doCheck = false;
   nativeCheckInputs = [
     git-binary
   ];
