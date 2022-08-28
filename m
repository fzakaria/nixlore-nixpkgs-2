From: "usrfriendly" <arinlares@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] enyo-launcher: 2.0.2 -> 2.0.5, renamed from enyo-doom
Date: Sun, 28 Aug 2022 03:31:57 +0000
Message-ID: <188557.patch.f0de0cf811e0@nixpkgs.nixlore.dev>
In-Reply-To: <188557@nixpkgs.nixlore.dev>
References: <188557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188557/commits/f0de0cf811e0e046f7c0f6ec2a5550e88d0426a3
X-GitHub-Login: usrfriendly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix      |  6 ++++++
 pkgs/games/enyo-doom/default.nix     | 25 -------------------------
 pkgs/games/enyo-launcher/default.nix | 25 +++++++++++++++++++++++++
 pkgs/top-level/aliases.nix           |  2 ++
 pkgs/top-level/all-packages.nix      |  2 +-
 5 files changed, 34 insertions(+), 26 deletions(-)
 delete mode 100644 pkgs/games/enyo-doom/default.nix
 create mode 100644 pkgs/games/enyo-launcher/default.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index bd95c545a4d7..0f736ea4bc08 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -13885,6 +13885,12 @@
     githubId = 120451;
     name = "Urban Skudnik";
   };
+  usrfriendly = {
+      name = "Arin Lares";
+      email = "arinlares@gmail.com";
+      github = "usrfriendly";
+      githubId = 2502060;
+    };
   utdemir = {
     email = "me@utdemir.com";
     github = "utdemir";
diff --git a/pkgs/games/enyo-doom/default.nix b/pkgs/games/enyo-doom/default.nix
deleted file mode 100644
index eeb4086f924e..000000000000
--- a/pkgs/games/enyo-doom/default.nix
+++ /dev/null
@@ -1,25 +0,0 @@
-{ mkDerivation, lib, fetchFromGitLab, cmake, qtbase }:
-
-mkDerivation rec {
-  pname = "enyo-doom";
-  version = "2.0.2";
-
-  src = fetchFromGitLab {
-    owner = "sdcofer70";
-    repo = "enyo-doom";
-    rev = version;
-    sha256 = "1s1vpwrrpb9c7r2b0k1j7dlsfasfzmi6prcwql4mxwixrl7f8ms1";
-  };
-
-  nativeBuildInputs = [ cmake ];
-
-  buildInputs = [ qtbase ];
-
-  meta = {
-    homepage = "https://gitlab.com/sdcofer70/enyo-doom";
-    description = "Frontend for Doom engines";
-    license = lib.licenses.gpl3Plus;
-    platforms = lib.platforms.unix;
-    maintainers = [ lib.maintainers.tadfisher ];
-  };
-}
diff --git a/pkgs/games/enyo-launcher/default.nix b/pkgs/games/enyo-launcher/default.nix
new file mode 100644
index 000000000000..170777cf5a35
--- /dev/null
+++ b/pkgs/games/enyo-launcher/default.nix
@@ -0,0 +1,25 @@
+{ mkDerivation, lib, fetchFromGitLab, cmake, qtbase }:
+
+mkDerivation rec {
+  pname = "enyo-launcher";
+  version = "2.0.5";
+
+  src = fetchFromGitLab {
+    owner = "sdcofer70";
+    repo = "enyo-launcher";
+    rev = version;
+    sha256 = "sha256-qdVP5QN2t0GK4VBWuFGrnRfgamQDZGRjwaAe6TIK604=";
+  };
+
+  nativeBuildInputs = [ cmake ];
+
+  buildInputs = [ qtbase ];
+
+  meta = {
+    homepage = "https://gitlab.com/sdcofer70/enyo-launcher";
+    description = "Frontend for Doom engines";
+    license = lib.licenses.gpl3Plus;
+    platforms = lib.platforms.unix;
+    maintainers = [ lib.maintainers.usrfriendly ];
+  };
+}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index b4f1034387db..605eff766916 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -325,6 +325,8 @@ mapAliases ({
   enblendenfuse = throw "'enblendenfuse' has been renamed to/replaced by 'enblend-enfuse'"; # Converted to throw 2022-02-22
   encryptr = throw "encryptr was removed because it reached end of life"; # Added 2022-02-06
   envdir = throw "envdir has been dropped due to the lack of maintenance from upstream since 2018"; # Added 2022-06-03
+  envelope = throw "envelope has been removed from nixpkgs, as it was unmaintained"; # Added 2021-08-05
+  enyo-doom = enyo-launcher; # Added 2022-09-09
   epoxy = libepoxy; # Added 2021-11-11
   epsxe = throw "epsxe has been removed from nixpkgs, as it was unmaintained."; # added 2021-12-15
   etcdctl = throw "'etcdctl' has been renamed to/replaced by 'etcd'"; # Converted to throw 2022-02-22
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3aef6eb81fd2..9bbe9fe977da 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -33468,7 +33468,7 @@ with pkgs;
 
   endless-sky = callPackage ../games/endless-sky { };
 
-  enyo-doom = libsForQt5.callPackage ../games/enyo-doom { };
+  enyo-launcher = libsForQt5.callPackage ../games/enyo-launcher { };
 
   eternity = callPackage ../games/eternity-engine { };
 
