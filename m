From: "BrinkOfBailout" <brinkofbailout@i2pmail.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/11] Added update functionality
Date: Sat, 12 Nov 2022 21:28:52 +0000
Message-ID: <200941.patch.f6a25f94348b@nixpkgs.nixlore.dev>
In-Reply-To: <200941@nixpkgs.nixlore.dev>
References: <200941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200941/commits/f6a25f94348b1f9fa400f4dc7cc367b0c7b8d489
X-GitHub-Login: brinkofbailout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../servers/web-apps/keyoxide-web/default.nix | 18 ++++++---
 pkgs/servers/web-apps/keyoxide-web/deps-hash  |  1 +
 .../web-apps/keyoxide-web/package-hash        |  1 +
 pkgs/servers/web-apps/keyoxide-web/update.nix | 40 +++++++++++++++++++
 pkgs/servers/web-apps/keyoxide-web/version    |  1 +
 5 files changed, 56 insertions(+), 5 deletions(-)
 create mode 100644 pkgs/servers/web-apps/keyoxide-web/deps-hash
 create mode 100644 pkgs/servers/web-apps/keyoxide-web/package-hash
 create mode 100644 pkgs/servers/web-apps/keyoxide-web/update.nix
 create mode 100644 pkgs/servers/web-apps/keyoxide-web/version

diff --git a/pkgs/servers/web-apps/keyoxide-web/default.nix b/pkgs/servers/web-apps/keyoxide-web/default.nix
index 6a63b87f6b98..6b2a8ef22610 100644
--- a/pkgs/servers/web-apps/keyoxide-web/default.nix
+++ b/pkgs/servers/web-apps/keyoxide-web/default.nix
@@ -4,24 +4,25 @@
 , fetchYarnDeps
 , mkYarnPackage
 , makeWrapper
+, callPackage
 }:
 let
   nodejs = nodejs-16_x;
 
   pname = "keyoxide-web";
-  version = "3.4.6";
+  version = lib.fileContents ./version;
 
   src = fetchTarball {
     url = "https://codeberg.org/keyoxide/${pname}/archive/${version}.tar.gz";
-    sha256 = "1jl93rqc0c1d5kw7yas7kabzwxdzba700gniaqyclbi8gxz5rq85";
+    sha256 = lib.fileContents ./package-hash;
   };
 in
-  mkYarnPackage rec {
-    inherit pname version src nodejs;
+  mkYarnPackage {
+    inherit pname version nodejs src;
 
     offlineCache = fetchYarnDeps {
       yarnLock = "${src}/yarn.lock";
-      sha256 = "ePKgLwpJas6krl8i5V5lH0zBM+0CYtTo5k5pduWa93s=";
+      sha256 = lib.fileContents ./deps-hash;
     };
 
     # Make node_modules writable
@@ -55,6 +56,13 @@ in
 
     doDist = false;
 
+    passthru = {
+      tests = {
+        inherit (nixosTests);
+      };
+      updateScript = callPackage ./update.nix {};
+    };
+
     meta = with lib; {
       homepage = "https://keyoxide.org";
       description = "A modern, secure and decentralized platform to prove your online identity.";
diff --git a/pkgs/servers/web-apps/keyoxide-web/deps-hash b/pkgs/servers/web-apps/keyoxide-web/deps-hash
new file mode 100644
index 000000000000..b6f0adb0fb19
--- /dev/null
+++ b/pkgs/servers/web-apps/keyoxide-web/deps-hash
@@ -0,0 +1 @@
+127hnz1m96jn4ghf2100gbsbrjv6xy83bnf8fmkq5rc7yzjl6cc5
diff --git a/pkgs/servers/web-apps/keyoxide-web/package-hash b/pkgs/servers/web-apps/keyoxide-web/package-hash
new file mode 100644
index 000000000000..c97c3ca43af8
--- /dev/null
+++ b/pkgs/servers/web-apps/keyoxide-web/package-hash
@@ -0,0 +1 @@
+18z0z277z63apwskm2xyd7pw58bv3jsbihqmwi53l151x0fpmqw7
diff --git a/pkgs/servers/web-apps/keyoxide-web/update.nix b/pkgs/servers/web-apps/keyoxide-web/update.nix
new file mode 100644
index 000000000000..ce19a4d0f561
--- /dev/null
+++ b/pkgs/servers/web-apps/keyoxide-web/update.nix
@@ -0,0 +1,40 @@
+{
+  lib
+  ,writeShellScript
+  ,coreutils
+  ,jq
+  ,common-updater-scripts
+  ,curl
+  ,wget
+  ,gnugrep
+  ,yarn
+  ,nix-prefetch
+  ,prefetch-yarn-deps
+}:
+writeShellScript "update-keyoxide-web" ''
+  set -xe
+  export PATH="${lib.makeBinPath [ gnugrep coreutils curl wget jq common-updater-scripts yarn prefetch-yarn-deps ]}:$PATH"
+
+  cd pkgs/servers/web-apps/keyoxide-web/
+
+  owner="keyoxide"
+  pname="keyoxide-web"
+
+  oldVersion=`nix-instantiate --eval -E "with import ../../../.. {}; lib.getVersion keyoxide-web" | tr -d '"'`
+  newVersion=`curl -s "https://codeberg.org/api/v1/repos/$owner/$pname/releases?limit=1" | jq -r '.[0].tag_name'`
+
+  if [ ! "$oldVersion" = "$newVersion" ]; then
+    url="https://codeberg.org/$owner/$pname/archive/$newVersion.tar.gz";
+    echo $newVersion > version
+
+    mkdir $pname
+    curl -s $url | tar -xz --directory $pname --strip-components=1
+    echo $(nix-hash --base32 --type sha256 $pname/) > package-hash
+    echo $(prefetch-yarn-deps $pname/yarn.lock) > deps-hash
+
+    rm -rf $pname
+  else
+    echo "keyoxide-web has already been updated!"
+  fi
+''
+
diff --git a/pkgs/servers/web-apps/keyoxide-web/version b/pkgs/servers/web-apps/keyoxide-web/version
new file mode 100644
index 000000000000..7921bd0c8927
--- /dev/null
+++ b/pkgs/servers/web-apps/keyoxide-web/version
@@ -0,0 +1 @@
+3.4.8
