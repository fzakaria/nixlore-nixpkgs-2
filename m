From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/21] ocamlPackages.ff: use Dune 3
Date: Tue, 11 Apr 2023 05:00:46 +0000
Message-ID: <225681.patch.23100ea3c8cb@nixpkgs.nixlore.dev>
In-Reply-To: <225681@nixpkgs.nixlore.dev>
References: <225681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225681/commits/23100ea3c8cbae76dd672d4c5ed67e668ac2061d
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/ff/default.nix | 1 +
 pkgs/development/ocaml-modules/ff/pbt.nix     | 1 +
 pkgs/development/ocaml-modules/ff/sig.nix     | 2 ++
 3 files changed, 4 insertions(+)

diff --git a/pkgs/development/ocaml-modules/ff/default.nix b/pkgs/development/ocaml-modules/ff/default.nix
index 5681b33cb768..bffec212b93e 100644
--- a/pkgs/development/ocaml-modules/ff/default.nix
+++ b/pkgs/development/ocaml-modules/ff/default.nix
@@ -3,6 +3,7 @@
 buildDunePackage rec {
   pname = "ff";
   inherit (ff-sig) version src;
+  duneVersion = "3";
 
   propagatedBuildInputs = [
     ff-sig
diff --git a/pkgs/development/ocaml-modules/ff/pbt.nix b/pkgs/development/ocaml-modules/ff/pbt.nix
index ffd78381127b..fe8234c2572c 100644
--- a/pkgs/development/ocaml-modules/ff/pbt.nix
+++ b/pkgs/development/ocaml-modules/ff/pbt.nix
@@ -5,6 +5,7 @@ buildDunePackage {
   inherit (ff-sig) version src;
 
   minimalOCamlVersion = "4.08";
+  duneVersion = "3";
 
   checkInputs = [
     alcotest
diff --git a/pkgs/development/ocaml-modules/ff/sig.nix b/pkgs/development/ocaml-modules/ff/sig.nix
index 503a26f63986..4043c45ceecf 100644
--- a/pkgs/development/ocaml-modules/ff/sig.nix
+++ b/pkgs/development/ocaml-modules/ff/sig.nix
@@ -10,6 +10,8 @@ buildDunePackage rec {
     sha256 = "sha256-IoUH4awMOa1pm/t8E5io87R0TZsAxJjGWaXhXjn/w+Y=";
   };
 
+  duneVersion = "3";
+
   propagatedBuildInputs = [
     zarith
   ];
