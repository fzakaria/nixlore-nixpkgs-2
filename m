From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] ocamlPackages.github-unix: fix for OCaml 5.0
Date: Thu, 15 Jun 2023 11:21:45 +0000
Message-ID: <237910.patch.9a1b76148747@nixpkgs.nixlore.dev>
In-Reply-To: <237910@nixpkgs.nixlore.dev>
References: <237910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237910/commits/9a1b76148747561febeb852c6e570101d35493f3
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 3b35517ee695ab9235ecf38b1cce01640c762e35)
---
 pkgs/development/ocaml-modules/github/unix.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/ocaml-modules/github/unix.nix b/pkgs/development/ocaml-modules/github/unix.nix
index 3f1897f82870..82dc6de6c052 100644
--- a/pkgs/development/ocaml-modules/github/unix.nix
+++ b/pkgs/development/ocaml-modules/github/unix.nix
@@ -6,7 +6,9 @@ buildDunePackage {
   pname = "github-unix";
   inherit (github) version src;
 
-  duneVersion = "3";
+  postPatch = ''
+    substituteInPlace unix/dune --replace 'github bytes' github
+  '';
 
   propagatedBuildInputs = [
     github
