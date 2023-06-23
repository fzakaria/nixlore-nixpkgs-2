From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ocamlPackages.carton-lwt: disable tests
Date: Fri, 23 Jun 2023 08:24:00 +0000
Message-ID: <239315.patch.5183c8d21d95@nixpkgs.nixlore.dev>
In-Reply-To: <239315@nixpkgs.nixlore.dev>
References: <239315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239315/commits/5183c8d21d95fa6c9e9c7ba97bd68066e8585209
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/carton/lwt.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/ocaml-modules/carton/lwt.nix b/pkgs/development/ocaml-modules/carton/lwt.nix
index 03333deff67a..cf07eca552ba 100644
--- a/pkgs/development/ocaml-modules/carton/lwt.nix
+++ b/pkgs/development/ocaml-modules/carton/lwt.nix
@@ -21,7 +21,9 @@ buildDunePackage {
     bigstringaf
   ];
 
-  doCheck = true;
+  # Tests fail with git 2.41
+  # see https://github.com/mirage/ocaml-git/issues/617
+  doCheck = false;
   nativeCheckInputs = [
     git-binary
   ];
