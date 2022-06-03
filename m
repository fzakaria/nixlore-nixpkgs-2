From: "Aaron Jheng" <wentworth@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jd: remove
Date: Fri, 03 Jun 2022 02:47:14 +0000
Message-ID: <176042.patch.2e3017b212e3@nixpkgs.nixlore.dev>
In-Reply-To: <176042@nixpkgs.nixlore.dev>
References: <176042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176042/commits/2e3017b212e3b7e0ac2f47083d14dd6122e4397e
X-GitHub-Login: aaronjheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

jd is lack of maintenance from upstream since 2016.
---
 pkgs/development/tools/jd/default.nix | 21 ---------------------
 pkgs/top-level/aliases.nix            |  1 +
 pkgs/top-level/all-packages.nix       |  2 --
 3 files changed, 1 insertion(+), 23 deletions(-)
 delete mode 100644 pkgs/development/tools/jd/default.nix

diff --git a/pkgs/development/tools/jd/default.nix b/pkgs/development/tools/jd/default.nix
deleted file mode 100644
index f6ed3f59ac0d..000000000000
--- a/pkgs/development/tools/jd/default.nix
+++ /dev/null
@@ -1,21 +0,0 @@
-{ lib, buildGoPackage, fetchFromGitHub }:
-
-buildGoPackage rec {
-  pname = "jd";
-  version = "0.3.1";
-
-  goPackagePath = "github.com/tidwall/jd";
-
-  src = fetchFromGitHub {
-    owner = "tidwall";
-    repo = "jd";
-    rev = "2729b5af166cfd72bd953ef8959b456c4db940fc";
-    sha256 = "sha256-sNiKPlpnASJs0gKLpyfRxQjZRN9JaCvPoQ0gd9GYRDY=";
-  };
-
-  meta = with lib; {
-    description = "Interactive JSON Editor";
-    license = licenses.mit;
-    maintainers = [ maintainers.np ];
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 7bfc9bfdc649..daa559a09546 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -614,6 +614,7 @@ mapAliases ({
   jamomacore = throw "jamomacore has been removed: abandoned upstream"; # Added 2020-11-21
   jbidwatcher = throw "jbidwatcher was discontinued in march 2021"; # Added 2021-03-15
   jbuilder = throw "'jbuilder' has been renamed to/replaced by 'dune_1'"; # Converted to throw 2022-02-22
+  jd = throw "jd has been dropped due to the lack of maintenance from upstream since 2016"; # Added 2022-06-03
   jellyfin_10_5 = throw "Jellyfin 10.5 is no longer supported and contains a security vulnerability. Please upgrade to a newer version"; # Added 2021-04-26
   joseki = throw "'joseki' has been renamed to/replaced by 'apache-jena-fuseki'"; # Converted to throw 2022-02-22
   journalbeat7 = throw "journalbeat has been removed upstream. Use filebeat with the journald input instead";
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 24744e9eefd4..4654f0f0ed94 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7254,8 +7254,6 @@ with pkgs;
 
   jc = with python3Packages; toPythonApplication jc;
 
-  jd = callPackage ../development/tools/jd { };
-
   jd-diff-patch = callPackage ../development/tools/jd-diff-patch { };
 
   jd-gui = callPackage ../tools/security/jd-gui { };
