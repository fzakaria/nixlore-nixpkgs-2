From: "bezmuth" <benkel97@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/68] ocamlPackages.git: 3.5.0 -> 3.9.0 ocamlPackages.git-mirage: init at 3.9.0
Date: Mon, 01 Aug 2022 01:26:22 +0000
Message-ID: <184394.patch.b5d5c4b16d41@nixpkgs.nixlore.dev>
In-Reply-To: <184394@nixpkgs.nixlore.dev>
References: <184394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184394/commits/b5d5c4b16d418e94555914e54ebca62bf7d2d94c
X-GitHub-Login: bezmuth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/git/cohttp-unix.nix         | 17 ----------
 pkgs/development/ocaml-modules/git/cohttp.nix | 19 -----------
 .../development/ocaml-modules/git/default.nix |  8 ++---
 pkgs/development/ocaml-modules/git/mirage.nix | 33 +++++++++++++++++++
 pkgs/development/ocaml-modules/git/unix.nix   | 24 +++++++-------
 5 files changed, 48 insertions(+), 53 deletions(-)
 delete mode 100644 pkgs/development/ocaml-modules/git/cohttp-unix.nix
 delete mode 100644 pkgs/development/ocaml-modules/git/cohttp.nix
 create mode 100644 pkgs/development/ocaml-modules/git/mirage.nix

diff --git a/pkgs/development/ocaml-modules/git/cohttp-unix.nix b/pkgs/development/ocaml-modules/git/cohttp-unix.nix
deleted file mode 100644
index ac6d423d58ae..000000000000
--- a/pkgs/development/ocaml-modules/git/cohttp-unix.nix
+++ /dev/null
@@ -1,17 +0,0 @@
-{ buildDunePackage, git, git-cohttp
-, cohttp-lwt-unix, cohttp-lwt, fmt, lwt, result, rresult, uri
-}:
-
-buildDunePackage {
-  pname = "git-cohttp-unix";
-
-  inherit (git) version src minimumOCamlVersion useDune2;
-
-  propagatedBuildInputs = [
-    git git-cohttp cohttp-lwt-unix cohttp-lwt fmt lwt result rresult uri
-  ];
-
-  meta = git.meta // {
-    description = "A package to use HTTP-based ocaml-git with Unix backend";
-  };
-}
diff --git a/pkgs/development/ocaml-modules/git/cohttp.nix b/pkgs/development/ocaml-modules/git/cohttp.nix
deleted file mode 100644
index e9126ba4bece..000000000000
--- a/pkgs/development/ocaml-modules/git/cohttp.nix
+++ /dev/null
@@ -1,19 +0,0 @@
-{ buildDunePackage, git
-, cohttp, cohttp-lwt, fmt, lwt, result, rresult, uri
-, alcotest, alcotest-lwt, bigstringaf, cstruct, logs
-, mirage-flow, ke
-}:
-
-buildDunePackage rec {
-  pname = "git-cohttp";
-
-  inherit (git) version minimumOCamlVersion src useDune2;
-
-  propagatedBuildInputs = [
-    git cohttp cohttp-lwt fmt lwt result rresult uri
-  ];
-
-  meta = git.meta // {
-    description = "A package to use HTTP-based ocaml-git with Unix backend";
-  };
-}
diff --git a/pkgs/development/ocaml-modules/git/default.nix b/pkgs/development/ocaml-modules/git/default.nix
index b359a397f313..7077e8dcc8df 100644
--- a/pkgs/development/ocaml-modules/git/default.nix
+++ b/pkgs/development/ocaml-modules/git/default.nix
@@ -2,20 +2,20 @@
 , alcotest, mtime, mirage-crypto-rng, tls, git-binary
 , angstrom, astring, cstruct, decompress, digestif, encore, duff, fmt, checkseum
 , fpath, ke, logs, lwt, ocamlgraph, uri, rresult, base64, hxd
-, result, bigstringaf, optint, mirage-flow, domain-name, emile
+, result, bigstringaf, optint, mirage-flow, domain-name, emile, bigarray-compat
 , mimic, carton, carton-lwt, carton-git, ipaddr, psq, crowbar, alcotest-lwt
 }:
 
 buildDunePackage rec {
   pname = "git";
-  version = "3.5.0";
+  version = "3.9.0";
 
   minimumOCamlVersion = "4.08";
   useDune2 = true;
 
   src = fetchurl {
     url = "https://github.com/mirage/ocaml-git/releases/download/${version}/git-${version}.tbz";
-    sha256 = "bcd5a0aef9957193cbaeeb17c22201e5ca4e815e67bbc696e88efdb38c25ec03";
+    sha256 = "0qynk1s6gp9g23n2l7zc541s3lgfi628xyhlj0ka7l7qks42bymb";
   };
 
   # remove changelog for the carton package
@@ -29,7 +29,7 @@ buildDunePackage rec {
   propagatedBuildInputs = [
     angstrom astring checkseum cstruct decompress digestif encore duff fmt fpath
     ke logs lwt ocamlgraph uri rresult result bigstringaf optint mirage-flow
-    domain-name emile mimic carton carton-lwt carton-git ipaddr psq hxd
+    domain-name emile mimic carton carton-lwt carton-git ipaddr psq hxd bigarray-compat
   ];
   checkInputs = [
     alcotest alcotest-lwt mtime mirage-crypto-rng tls git-binary crowbar
diff --git a/pkgs/development/ocaml-modules/git/mirage.nix b/pkgs/development/ocaml-modules/git/mirage.nix
new file mode 100644
index 000000000000..0b7cd6ae7337
--- /dev/null
+++ b/pkgs/development/ocaml-modules/git/mirage.nix
@@ -0,0 +1,33 @@
+{ buildDunePackage, mimic, mimic-happy-eyeballs, git, git-paf, awa, awa-mirage, dns, dns-client, tls,
+tls-mirage, hex, happy-eyeballs, ca-certs-nss, mirage-crypto, ptime, x509, tcpip,
+domain-name, fmt, ipaddr, lwt, mirage-clock, mirage-flow, mirage-random,
+mirage-time, result, rresult, alcotest, alcotest-lwt, bigstringaf, logs, ke, cstruct
+}:
+
+buildDunePackage {
+  pname = "git-mirage";
+  inherit (git) version src minimumOCamlVersion;
+
+  useDune2 = true;
+
+  buildInputs = [
+    git git-paf awa awa-mirage dns dns-client tls
+    tls-mirage happy-eyeballs ca-certs-nss mirage-crypto ptime x509 tcpip
+    domain-name fmt ipaddr lwt mirage-clock mirage-flow mirage-random
+    mirage-time result rresult mimic mimic-happy-eyeballs hex
+
+  ];
+
+  propagatedBuildInputs = [
+  ];
+
+  checkInputs = [
+    alcotest alcotest-lwt ke bigstringaf cstruct logs
+  ];
+  doCheck = true;
+
+  meta = {
+    description = "A package to use ocaml-git with MirageOS backend";
+    inherit (git.meta) homepage license maintainers;
+  };
+}
diff --git a/pkgs/development/ocaml-modules/git/unix.nix b/pkgs/development/ocaml-modules/git/unix.nix
index 3e5f464cea06..8882f5e6c29a 100644
--- a/pkgs/development/ocaml-modules/git/unix.nix
+++ b/pkgs/development/ocaml-modules/git/unix.nix
@@ -1,13 +1,13 @@
 { buildDunePackage, git
 , mmap, rresult, result, bigstringaf
-, fmt, bos, fpath, uri, digestif, logs, lwt, git-cohttp-unix
-, mirage-clock, mirage-clock-unix, astring, awa, cmdliner
-, cohttp-lwt-unix, decompress, domain-name, ipaddr, mtime
+, fmt, bos, fpath, uri, digestif, logs, lwt
+, mirage-clock, mirage-clock-unix, astring, awa, cmdliner_1_1
+, cohttp-lwt-unix, decompress, domain-name, ipaddr, mtime, happy-eyeballs-lwt, mirage-unix
 , tcpip, awa-mirage, mirage-flow
 , alcotest, alcotest-lwt, base64, cstruct
 , ke, mirage-crypto-rng, ocurl, git-binary
-, ptime, mimic, ca-certs-nss, tls, tls-mirage
-, cacert
+, ptime, mimic, mimic-happy-eyeballs, ca-certs-nss, tls, tls-mirage
+, cacert, git-mirage, hex, git-paf, mirage-time
 }:
 
 buildDunePackage {
@@ -16,17 +16,15 @@ buildDunePackage {
 
   useDune2 = true;
 
-  buildInputs = [
-    awa awa-mirage cmdliner git-cohttp-unix
-    mirage-clock mirage-clock-unix tcpip
-  ];
   propagatedBuildInputs = [
-    mmap rresult result bigstringaf
+    rresult result bigstringaf
     fmt bos fpath uri digestif logs lwt
-    astring cohttp-lwt-unix decompress
+    astring decompress
     domain-name ipaddr mtime mirage-flow
-    cstruct ptime mimic ca-certs-nss
-    tls tls-mirage
+    cstruct ptime mimic mimic-happy-eyeballs ca-certs-nss
+    tls tls-mirage git-mirage hex git-paf mirage-time
+    happy-eyeballs-lwt  mirage-unix awa awa-mirage cmdliner_1_1 git
+    mirage-clock mirage-clock-unix tcpip
   ];
   checkInputs = [
     alcotest alcotest-lwt base64 ke
