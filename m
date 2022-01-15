From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.ca-certs: disable test suite expecting nss db
Date: Sat, 15 Jan 2022 11:32:46 +0000
Message-ID: <155097.patch.786f33e89b87@nixpkgs.nixlore.dev>
In-Reply-To: <155097@nixpkgs.nixlore.dev>
References: <155097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155097/commits/786f33e89b872c1dba4388626bbf67795c453f1c
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nss-cacert has updated a few certificates, including Google's which
breaks the test suite of ca-certs expecting the old version.

(cherry picked from commit d1cc3df792ff0cc1169709b3a86cc7f70c3ed947)
---
 pkgs/development/ocaml-modules/ca-certs/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/ocaml-modules/ca-certs/default.nix b/pkgs/development/ocaml-modules/ca-certs/default.nix
index acf869dbd275..ce8993b465eb 100644
--- a/pkgs/development/ocaml-modules/ca-certs/default.nix
+++ b/pkgs/development/ocaml-modules/ca-certs/default.nix
@@ -18,7 +18,8 @@ buildDunePackage rec {
 
   propagatedBuildInputs = [ bos fpath rresult ptime mirage-crypto x509 astring logs ];
 
-  doCheck = true;
+  # Assumes nss-cacert < 3.74 https://github.com/mirage/ca-certs/issues/21
+  doCheck = false;
   checkInputs = [
     cacert    # for /etc/ssl/certs/ca-bundle.crt
     alcotest
