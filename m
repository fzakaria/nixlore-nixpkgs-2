From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] ocamlPackages.mirage-unix: use Dune 3
Date: Fri, 10 Mar 2023 19:54:16 +0000
Message-ID: <220543.patch.2ac2434fe090@nixpkgs.nixlore.dev>
In-Reply-To: <220543@nixpkgs.nixlore.dev>
References: <220543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220543/commits/2ac2434fe090f5a636edb564d19471673c2951c7
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/mirage-unix/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/ocaml-modules/mirage-unix/default.nix b/pkgs/development/ocaml-modules/mirage-unix/default.nix
index 3663e4b9cb71..c0ce9fec102c 100644
--- a/pkgs/development/ocaml-modules/mirage-unix/default.nix
+++ b/pkgs/development/ocaml-modules/mirage-unix/default.nix
@@ -4,9 +4,11 @@ buildDunePackage rec {
   pname = "mirage-unix";
   version = "5.0.1";
 
+  duneVersion = "3";
+
   src = fetchurl {
     url = "https://github.com/mirage/${pname}/releases/download/v${version}/${pname}-${version}.tbz";
-    sha256 = "sha256-U1oLznUDBcJLcVygfSiyl5qRLDM27cm/WrjT0vSGhPg=";
+    hash = "sha256-U1oLznUDBcJLcVygfSiyl5qRLDM27cm/WrjT0vSGhPg=";
   };
 
   propagatedBuildInputs = [ lwt duration mirage-runtime ];
