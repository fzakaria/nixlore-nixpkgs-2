From: "sternenseemann" <0rpkxez4ksa01gb3typccl0i@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/13] ocamlPackages.git-unix: move into git directory
Date: Wed, 20 Jan 2021 16:22:19 +0000
Message-ID: <110184.patch.a89a2a8d971c@nixpkgs.nixlore.dev>
In-Reply-To: <110184@nixpkgs.nixlore.dev>
References: <110184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110184/commits/a89a2a8d971caa8e7f9cbcaba616787d4a60c099
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/git-unix/default.nix        | 20 -------------------
 pkgs/development/ocaml-modules/git/unix.nix   | 20 +++++++++++++++++++
 pkgs/top-level/ocaml-packages.nix             |  2 +-
 3 files changed, 21 insertions(+), 21 deletions(-)
 delete mode 100644 pkgs/development/ocaml-modules/git-unix/default.nix
 create mode 100644 pkgs/development/ocaml-modules/git/unix.nix

diff --git a/pkgs/development/ocaml-modules/git-unix/default.nix b/pkgs/development/ocaml-modules/git-unix/default.nix
deleted file mode 100644
index 6ee6ef21c15e..000000000000
--- a/pkgs/development/ocaml-modules/git-unix/default.nix
+++ /dev/null
@@ -1,20 +0,0 @@
-{ stdenv, buildDunePackage, git-http, cohttp, cohttp-lwt-unix
-, mmap, cmdliner, mtime, alcotest, mirage-crypto-rng, tls
-, io-page, git-binary
-}:
-
-buildDunePackage {
-  pname = "git-unix";
-  inherit (git-http) version src minimumOCamlVersion;
-
-  useDune2 = true;
-
-  propagatedBuildInputs = [ mmap cmdliner git-http cohttp cohttp-lwt-unix mtime ];
-  checkInputs = [ alcotest mirage-crypto-rng tls io-page git-binary ];
-  doCheck = !stdenv.isAarch64;
-
-  meta = {
-    description = "Unix backend for the Git protocol(s)";
-    inherit (git-http.meta) homepage license maintainers;
-  };
-}
diff --git a/pkgs/development/ocaml-modules/git/unix.nix b/pkgs/development/ocaml-modules/git/unix.nix
new file mode 100644
index 000000000000..6ee6ef21c15e
--- /dev/null
+++ b/pkgs/development/ocaml-modules/git/unix.nix
@@ -0,0 +1,20 @@
+{ stdenv, buildDunePackage, git-http, cohttp, cohttp-lwt-unix
+, mmap, cmdliner, mtime, alcotest, mirage-crypto-rng, tls
+, io-page, git-binary
+}:
+
+buildDunePackage {
+  pname = "git-unix";
+  inherit (git-http) version src minimumOCamlVersion;
+
+  useDune2 = true;
+
+  propagatedBuildInputs = [ mmap cmdliner git-http cohttp cohttp-lwt-unix mtime ];
+  checkInputs = [ alcotest mirage-crypto-rng tls io-page git-binary ];
+  doCheck = !stdenv.isAarch64;
+
+  meta = {
+    description = "Unix backend for the Git protocol(s)";
+    inherit (git-http.meta) homepage license maintainers;
+  };
+}
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index 1f78603f4a02..34a33e069000 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -431,7 +431,7 @@ let
       git-binary = pkgs.git;
     };
 
-    git-unix = callPackage ../development/ocaml-modules/git-unix {
+    git-unix = callPackage ../development/ocaml-modules/git/unix.nix {
       git-binary = pkgs.git;
     };
 
