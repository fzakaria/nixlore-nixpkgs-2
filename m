From: "sternenseemann" <0rpkxez4ksa01gb3typccl0i@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/13] ocamlPackages.git-http: remove at 2.1.3
Date: Wed, 20 Jan 2021 16:22:18 +0000
Message-ID: <110184.patch.a05c34ea1aac@nixpkgs.nixlore.dev>
In-Reply-To: <110184@nixpkgs.nixlore.dev>
References: <110184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110184/commits/a05c34ea1aac519e233c9b36d6a7e0590d11fc84
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/git-http/default.nix            | 15 ---------------
 pkgs/top-level/ocaml-packages.nix                 |  2 --
 2 files changed, 17 deletions(-)
 delete mode 100644 pkgs/development/ocaml-modules/git-http/default.nix

diff --git a/pkgs/development/ocaml-modules/git-http/default.nix b/pkgs/development/ocaml-modules/git-http/default.nix
deleted file mode 100644
index 54bd5c2da233..000000000000
--- a/pkgs/development/ocaml-modules/git-http/default.nix
+++ /dev/null
@@ -1,15 +0,0 @@
-{ buildDunePackage, git, cohttp, cohttp-lwt }:
-
-buildDunePackage {
-  pname = "git-http";
-  inherit (git) version src minimumOCamlVersion;
-
-  useDune2 = true;
-
-  propagatedBuildInputs = [ git cohttp cohttp-lwt ];
-
-  meta = {
-    description = "Client implementation of the “Smart” HTTP Git protocol in pure OCaml";
-    inherit (git.meta) homepage license maintainers;
-  };
-}
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index 09d8070f3dea..1f78603f4a02 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -431,8 +431,6 @@ let
       git-binary = pkgs.git;
     };
 
-    git-http = callPackage ../development/ocaml-modules/git-http { };
-
     git-unix = callPackage ../development/ocaml-modules/git-unix {
       git-binary = pkgs.git;
     };
