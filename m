From: "Cobalt" <cobalt@cobalt.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] fix: Move catppuccin-sddm theme and apply suggested changes
Date: Sat, 01 Jul 2023 23:45:14 +0000
Message-ID: <240990.patch.517edfbaeaad@nixpkgs.nixlore.dev>
In-Reply-To: <240990@nixpkgs.nixlore.dev>
References: <240990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240990/commits/517edfbaeaad7c040ffa212334e4584816f2a2d1
X-GitHub-Login: Chaostheorie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The derivation was renamed to fit in with the other catppuccin themes and moved to the top-level.
Additionally, a maintainer was added and the version number changed.
---
 maintainers/maintainer-list.nix               | 100 ++++++++++--------
 .../display-managers/sddm/sddm-catppuccin.nix |  27 -----
 pkgs/data/themes/catppuccin-sddm/default.nix  |  25 +++++
 pkgs/top-level/all-packages.nix               |   2 +
 pkgs/top-level/qt5-packages.nix               |   1 -
 5 files changed, 82 insertions(+), 73 deletions(-)
 delete mode 100644 pkgs/applications/display-managers/sddm/sddm-catppuccin.nix
 create mode 100644 pkgs/data/themes/catppuccin-sddm/default.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 23e585871ace..72cc8a61faf5 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -1,61 +1,61 @@
 /* List of NixOS maintainers.
-    ```nix
-    handle = {
-      # Required
-      name = "Your name";
+  ```nix
+  handle = {
+  # Required
+  name = "Your name";
 
-      # Optional, but at least one of email, matrix or githubId must be given
-      email = "address@example.org";
-      matrix = "@user:example.org";
-      github = "GithubUsername";
-      githubId = your-github-id;
+  # Optional, but at least one of email, matrix or githubId must be given
+  email = "address@example.org";
+  matrix = "@user:example.org";
+  github = "GithubUsername";
+  githubId = your-github-id;
 
-      keys = [{
-        fingerprint = "AAAA BBBB CCCC DDDD EEEE  FFFF 0000 1111 2222 3333";
-      }];
-    };
-    ```
+  keys = [{
+  fingerprint = "AAAA BBBB CCCC DDDD EEEE  FFFF 0000 1111 2222 3333";
+  }];
+  };
+  ```
 
-    where
+  where
 
-    - `handle` is the handle you are going to use in nixpkgs expressions,
-    - `name` is your, preferably real, name,
-    - `email` is your maintainer email address,
-    - `matrix` is your Matrix user ID,
-    - `github` is your GitHub handle (as it appears in the URL of your profile page, `https://github.com/<userhandle>`),
-    - `githubId` is your GitHub user ID, which can be found at `https://api.github.com/users/<userhandle>`,
-    - `keys` is a list of your PGP/GPG key fingerprints.
+  - `handle` is the handle you are going to use in nixpkgs expressions,
+  - `name` is your, preferably real, name,
+  - `email` is your maintainer email address,
+  - `matrix` is your Matrix user ID,
+  - `github` is your GitHub handle (as it appears in the URL of your profile page, `https://github.com/<userhandle>`),
+  - `githubId` is your GitHub user ID, which can be found at `https://api.github.com/users/<userhandle>`,
+  - `keys` is a list of your PGP/GPG key fingerprints.
 
-    Specifying a GitHub account ensures that you automatically get a review request on
-    pull requests that modify a package for which you are a maintainer.
+  Specifying a GitHub account ensures that you automatically get a review request on
+  pull requests that modify a package for which you are a maintainer.
 
-    `handle == github` is strongly preferred whenever `github` is an acceptable attribute name and is short and convenient.
+  `handle == github` is strongly preferred whenever `github` is an acceptable attribute name and is short and convenient.
 
-    If `github` begins with a numeral, `handle` should be prefixed with an underscore.
-    ```nix
-    _1example = {
-      github = "1example";
-    };
-    ```
+  If `github` begins with a numeral, `handle` should be prefixed with an underscore.
+  ```nix
+  _1example = {
+  github = "1example";
+  };
+  ```
 
-    Add PGP/GPG keys only if you actually use them to sign commits and/or mail.
+  Add PGP/GPG keys only if you actually use them to sign commits and/or mail.
 
-    To get the required PGP/GPG values for a key run
-    ```shell
-    gpg --fingerprint <email> | head -n 2
-    ```
+  To get the required PGP/GPG values for a key run
+  ```shell
+  gpg --fingerprint <email> | head -n 2
+  ```
 
-    !!! Note that PGP/GPG values stored here are for informational purposes only, don't use this file as a source of truth.
+  !!! Note that PGP/GPG values stored here are for informational purposes only, don't use this file as a source of truth.
 
-    More fields may be added in the future, however, in order to comply with GDPR this file should stay as minimal as possible.
+  More fields may be added in the future, however, in order to comply with GDPR this file should stay as minimal as possible.
 
-    When editing this file:
-     * keep the list alphabetically sorted, check with:
-         nix-instantiate --eval maintainers/scripts/check-maintainers-sorted.nix
-     * test the validity of the format with:
-         nix-build lib/tests/maintainers.nix
+  When editing this file:
+  * keep the list alphabetically sorted, check with:
+  nix-instantiate --eval maintainers/scripts/check-maintainers-sorted.nix
+  * test the validity of the format with:
+  nix-build lib/tests/maintainers.nix
 
-    See `./scripts/check-maintainer-github-handles.sh` for an example on how to work with this data.
+  See `./scripts/check-maintainer-github-handles.sh` for an example on how to work with this data.
 */
 {
   _0qq = {
@@ -3134,6 +3134,16 @@
     githubId = 7003738;
     matrix = "@charles:computer.surgery";
   };
+  cobalt = {
+    name = "Cobalt";
+
+    email = "cobalt@cobalt.rocks";
+    github = "Chaostheorie";
+
+    keys = [{
+      fingerprint = "6F56 756B C71F EF26 941F  B9DA 1184 0F5F 47F3 CE96";
+    }];
+  };
   cobbal = {
     email = "andrew.cobb@gmail.com";
     github = "cobbal";
@@ -18297,7 +18307,7 @@
   zzzsy = {
     email = "me@zzzsy.top";
     github = "zzzsyyy";
-    githubId = 	59917878;
+    githubId = 59917878;
     name = "Mathias Zhang";
   };
 }
diff --git a/pkgs/applications/display-managers/sddm/sddm-catppuccin.nix b/pkgs/applications/display-managers/sddm/sddm-catppuccin.nix
deleted file mode 100644
index c15185182ba3..000000000000
--- a/pkgs/applications/display-managers/sddm/sddm-catppuccin.nix
+++ /dev/null
@@ -1,27 +0,0 @@
-{ stdenv, lib, fetchFromGitHub, flavor ? "mocha" }:
-stdenv.mkDerivation {
-  pname = "sddm-catppuccin-theme";
-  version = "0.0.0b0";
-
-  dontBuild = true;
-  installPhase = ''
-    mkdir -p $out/share/sddm/themes
-    mv src/catppuccin-${flavor} $out/share/sddm/themes/catppuccin-${flavor}
-  '';
-
-  src = fetchFromGitHub {
-    owner = "catppuccin";
-    repo = "sddm";
-    # Main @ bde6932
-    rev = "bde6932e1ae0f8fdda76eff5c81ea8d3b7d653c0";
-    sha256 = "ceaK/I5lhFz6c+UafQyQVJIzzPxjmsscBgj8130D4dE=";
-  };
-
-  meta = {
-    description = "Soothing pastel theme for SDDM";
-    homepage = "https://github.com/catppuccin/sddm";
-    maintainers = [ ];
-    platforms = lib.platforms.linux;
-    license = [ lib.licenses.mit ];
-  };
-}
diff --git a/pkgs/data/themes/catppuccin-sddm/default.nix b/pkgs/data/themes/catppuccin-sddm/default.nix
new file mode 100644
index 000000000000..34905aba2581
--- /dev/null
+++ b/pkgs/data/themes/catppuccin-sddm/default.nix
@@ -0,0 +1,25 @@
+{ stdenv, lib, fetchFromGitHub, flavor ? "mocha" }:
+stdenv.mkDerivation {
+  pname = "sddm-catppuccin-theme";
+  version = "unstable-2022-12-03";
+
+  src = fetchFromGitHub {
+    owner = "catppuccin";
+    repo = "sddm";
+    rev = "bde6932e1ae0f8fdda76eff5c81ea8d3b7d653c0";
+    sha256 = "ceaK/I5lhFz6c+UafQyQVJIzzPxjmsscBgj8130D4dE=";
+  };
+
+  installPhase = ''
+    mkdir -p $out/share/sddm/themes
+    mv src/catppuccin-${flavor} $out/share/sddm/themes/catppuccin-${flavor}
+  '';
+
+  meta = {
+    description = "Soothing pastel theme for SDDM";
+    homepage = "https://github.com/catppuccin/sddm";
+    maintainers = [ lib.maintainers.cobalt ];
+    platforms = lib.platforms.linux;
+    license = [ lib.licenses.mit ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ae6f3be59fef..f93184cdccca 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -413,6 +413,8 @@ with pkgs;
 
   catppuccin-plymouth = callPackage ../data/themes/catppuccin-plymouth { };
 
+  catppuccin-sddm = callPackage ../data/themes/catppuccin-sddm { };
+
   btdu = callPackage ../tools/misc/btdu { };
 
   ccal = callPackage ../tools/misc/ccal { };
diff --git a/pkgs/top-level/qt5-packages.nix b/pkgs/top-level/qt5-packages.nix
index d7ad50f8479a..58c2e2001839 100644
--- a/pkgs/top-level/qt5-packages.nix
+++ b/pkgs/top-level/qt5-packages.nix
@@ -235,7 +235,6 @@ in (kdeFrameworks // plasmaMobileGear // plasma5 // plasma5.thirdParty // kdeGea
   # Not a library, but we do want it to be built for every qt version there
   # is, to allow users to choose the right build if needed.
   sddm = callPackage ../applications/display-managers/sddm { };
-  sddm-catppuccin = callPackage ../applications/display-managers/sddm/sddm-catppuccin.nix {};
 
   signond = callPackage ../development/libraries/signond {};
 
