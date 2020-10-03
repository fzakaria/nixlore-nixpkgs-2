From: "Aaron L. Zeng" <me@bcc32.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.patdiff: init at 0.13
Date: Sat, 03 Oct 2020 16:54:02 +0000
Message-ID: <99491.patch.95b37aced06b@nixpkgs.nixlore.dev>
In-Reply-To: <99491@nixpkgs.nixlore.dev>
References: <99491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99491/commits/95b37aced06b4326d845c3c3e41c8e547622cd29
X-GitHub-Login: bcc32
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/janestreet/0.13.nix | 8 ++++++++
 pkgs/top-level/ocaml-packages.nix                  | 2 +-
 2 files changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/ocaml-modules/janestreet/0.13.nix b/pkgs/development/ocaml-modules/janestreet/0.13.nix
index b92027a65a0d..52d11a33e9cf 100644
--- a/pkgs/development/ocaml-modules/janestreet/0.13.nix
+++ b/pkgs/development/ocaml-modules/janestreet/0.13.nix
@@ -3,6 +3,7 @@
 , dune-configurator
 , num
 , octavius
+, ocaml_pcre
 , ppxlib
 , re
 , openssl
@@ -470,6 +471,13 @@ rec {
     propagatedBuildInputs = [ core_kernel ];
   };
 
+  patdiff = janePackage {
+    pname = "patdiff";
+    hash = "1yqvxdmkgcwgx3npgncpdqwkpdxiqr1q41wci7589s8z7xi5nwyz";
+    propagatedBuildInputs = [ core ocaml_pcre patience_diff ];
+    meta.description = "File Diff using the Patience Diff algorithm";
+  };
+
   ecaml = janePackage {
     pname = "ecaml";
     hash = "0jmmsi1m7d4cl5mnw6v9h4ng29anwxy73a6qfi28lgpzafn452bc";
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index 95c1bb300af5..4a925f3a07e5 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -1021,7 +1021,7 @@ let
     janeStreet =
     if lib.versionOlder "4.08" ocaml.version
     then import ../development/ocaml-modules/janestreet/0.13.nix {
-      inherit ctypes dune-configurator janePackage num octavius ppxlib re;
+      inherit ctypes dune-configurator janePackage num octavius ocaml_pcre ppxlib re;
       inherit (pkgs) openssl;
     }
     else if lib.versionOlder "4.07" ocaml.version
