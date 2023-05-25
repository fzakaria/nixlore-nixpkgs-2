From: "figsoda" <figsoda@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bukut: remove
Date: Thu, 25 May 2023 03:08:50 +0000
Message-ID: <233912.patch.4bd19dd772fb@nixpkgs.nixlore.dev>
In-Reply-To: <233912@nixpkgs.nixlore.dev>
References: <233912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233912/commits/4bd19dd772fb85ce882f5b3c0dba365f8e863e6a
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/bukut/default.nix | 28 ------------------------
 pkgs/top-level/aliases.nix               |  1 +
 pkgs/top-level/all-packages.nix          |  2 --
 3 files changed, 1 insertion(+), 30 deletions(-)
 delete mode 100644 pkgs/applications/misc/bukut/default.nix

diff --git a/pkgs/applications/misc/bukut/default.nix b/pkgs/applications/misc/bukut/default.nix
deleted file mode 100644
index 0e38afe7955c..000000000000
--- a/pkgs/applications/misc/bukut/default.nix
+++ /dev/null
@@ -1,28 +0,0 @@
-{ lib, python3, fetchFromGitHub }:
-
-with python3.pkgs; buildPythonApplication rec {
-  pname = "bukut";
-  version = "0.11";
-
-  src = fetchFromGitHub {
-    owner = "peterjschroeder";
-    repo = "bukut";
-    rev = "v${version}";
-    sha256 = "sha256-Hp9/tSdRNAoll/fYNJuhYC7cgy5AK3PUtYUsS6zsz1Y=";
-  };
-
-  propagatedBuildInputs = [
-    asciimatics
-    beautifulsoup4
-    natsort
-    pyperclip
-    pyxdg
-  ];
-
-  meta = with lib; {
-    description = "Text user interface for buku bookmark manager";
-    homepage = "https://github.com/peterjschroeder/bukut";
-    license = licenses.gpl3Only;
-    maintainers = with maintainers; [ taha ];
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index d8c9031033d8..655d76c2be5c 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -165,6 +165,7 @@ mapAliases ({
   btrfsProgs = throw "'btrfsProgs' has been renamed to/replaced by 'btrfs-progs'"; # Converted to throw 2022-02-22
   bud = throw "bud has been removed: abandoned by upstream"; # Added 2022-03-14
   inherit (libsForQt5.mauiPackages) buho; # added 2022-05-17
+  bukut = throw "bukut has been removed since it has been archived by upstream"; # Added 2023-05-24
   buttersink = throw "buttersink has been removed: abandoned by upstream"; # Added 2022-04-05
   # Shorter names; keep the longer name for back-compat. Added 2023-04-11
   buildFHSUserEnv = buildFHSEnv;
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 12d50486e9f6..4ef3fc52b6f7 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6119,8 +6119,6 @@ with pkgs;
 
   buku = callPackage ../applications/misc/buku { };
 
-  bukut = callPackage ../applications/misc/bukut { };
-
   byzanz = callPackage ../applications/video/byzanz { };
 
   algolia-cli = callPackage ../development/tools/algolia-cli { };
