From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] coqPackages.serapi: minor rewrite of `defaultVersion`
Date: Sun, 05 Dec 2021 20:25:25 +0000
Message-ID: <148775.patch.f697c5afcac6@nixpkgs.nixlore.dev>
In-Reply-To: <148775@nixpkgs.nixlore.dev>
References: <148775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148775/commits/f697c5afcac68b8081899810e23dba7c6b045937
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/coq-modules/serapi/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/coq-modules/serapi/default.nix b/pkgs/development/coq-modules/serapi/default.nix
index cb54ccba82fb..383151a1cb5e 100644
--- a/pkgs/development/coq-modules/serapi/default.nix
+++ b/pkgs/development/coq-modules/serapi/default.nix
@@ -29,10 +29,10 @@ in
   inherit version release;
 
   defaultVersion =  with versions;
-    if isEq "8.14" coq.version && isLt "4.12" coq.ocamlPackages.ocaml.version
-    then "8.14.0+0.14.0"
+    if isGe "4.12" coq.ocamlPackages.ocaml.version then null
     else
     switch coq.version [
+      { case = isEq "8.14"; out = "8.14.0+0.14.0"; }
       { case = isEq "8.13"; out = "8.13.0+0.13.0"; }
       { case = isEq "8.12"; out = "8.12.0+0.12.1"; }
       { case = isEq "8.11"; out = "8.11.0+0.11.1"; }
