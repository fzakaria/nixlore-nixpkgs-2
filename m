From: "Luis Hebendanz" <luis.nixos@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] Added fetchfirefoxaddon
Date: Sun, 28 Jun 2020 14:18:15 +0000
Message-ID: <91724.patch.397597f731de@nixpkgs.nixlore.dev>
In-Reply-To: <91724@nixpkgs.nixlore.dev>
References: <91724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91724/commits/397597f731de70130ee3949a22c99c6236c16c06
X-GitHub-Login: Qubasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/browsers/firefox/wrapper.nix   | 41 ++++---------------
 .../fetchfirefoxaddon/default.nix             | 38 +++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 3 files changed, 49 insertions(+), 32 deletions(-)
 create mode 100644 pkgs/build-support/fetchfirefoxaddon/default.nix

diff --git a/pkgs/applications/networking/browsers/firefox/wrapper.nix b/pkgs/applications/networking/browsers/firefox/wrapper.nix
index 5f4ce80bd7ac..a95e871b3069 100644
--- a/pkgs/applications/networking/browsers/firefox/wrapper.nix
+++ b/pkgs/applications/networking/browsers/firefox/wrapper.nix
@@ -35,9 +35,13 @@ let
     , cfg ? config.${browserName} or {}
 
     ## Following options are needed for extra prefs & policies
+    # For more information about anti tracking (german website)
+    # vist https://wiki.kairaven.de/open/app/firefo
     , extraPrefs ? ""
+    # For more information about policies visit
+    # https://github.com/mozilla/policy-templates#enterprisepoliciesenabled
     , extraPolicies ? {}
-    , firefoxLibName ? "firefox"
+    , firefoxLibName ? "firefox" # Important for tor package or the like
     , extraExtensions ? [ ]
     }:
 
@@ -98,37 +102,10 @@ let
         (builtins.toJSON enterprisePolicies);
 
       extensions = builtins.map (a:
-        if ! (builtins.hasAttr "name" a) || ! (builtins.isString a.name) then
-          throw "Firefox addon needs a name attribute"
-        else if ! (builtins.hasAttr "url" a) || ! (builtins.isString a.url) then
-          throw "Addon ${a.pname} needs an url"
-        else if ! (builtins.hasAttr "sha256" a) || ! (builtins.isString a.sha256) then
-          throw "Addon ${a.pname} needs an sha256 checksum"
-        else stdenv.mkDerivation rec {
-          pname = a.name;
-          version = "1.0";
-          src = fetchurl {
-            url = a.url;
-            sha256 = a.sha256;
-          };
-
-          phases = [ "buildPhase" ];
-
-          extid = "${a.sha256}@${a.name}";
-
-          buildInputs = [ zip unzip jq ];
-
-          buildPhase = ''
-            UUID="${extid}"
-            mkdir -p "$out/$UUID"
-            unzip -q ${src} -d "$out/$UUID"
-            NEW_MANIFEST=$(jq '. + {"applications": { "gecko": { "id": "${extid}" }}, "browser_specific_settings":{"gecko":{"id": "${extid}"}}}' "$out/$UUID/manifest.json")
-            echo "$NEW_MANIFEST" > "$out/$UUID/manifest.json"
-            cd "$out/$UUID"
-            zip -r -q -FS "$out/$UUID.xpi" *
-            rm -r "$out/$UUID"
-            '';
-              }
+        if ! (builtins.hasAttr "extid" a) then
+        throw "extraExtensions has an invalid entry. Missing extid attribute. Please use fetchfirefoxaddon"
+        else
+        a
       ) extraExtensions;
 
       enterprisePolicies =
diff --git a/pkgs/build-support/fetchfirefoxaddon/default.nix b/pkgs/build-support/fetchfirefoxaddon/default.nix
new file mode 100644
index 000000000000..b199a46e7934
--- /dev/null
+++ b/pkgs/build-support/fetchfirefoxaddon/default.nix
@@ -0,0 +1,38 @@
+{stdenv, lib, coreutils, unzip, jq, zip, fetchurl,writeScript,  ...}:
+let
+
+in
+  { name,
+  url,
+  sha256,
+}:
+
+stdenv.mkDerivation rec {
+
+  inherit name;
+  extid = "${sha256}@${name}";
+  passthru = {
+    exitd=extid;
+  };
+
+  builder = writeScript "xpibuilder" ''
+    source $stdenv/setup
+
+    header "firefox addon $name into $out"
+
+    UUID="${extid}"
+    mkdir -p "$out/$UUID"
+    unzip -q ${src} -d "$out/$UUID"
+    NEW_MANIFEST=$(jq '. + {"applications": { "gecko": { "id": "${extid}" }}, "browser_specific_settings":{"gecko":{"id": "${extid}"}}}' "$out/$UUID/manifest.json")
+    echo "$NEW_MANIFEST" > "$out/$UUID/manifest.json"
+    cd "$out/$UUID"
+    zip -r -q -FS "$out/$UUID.xpi" *
+    rm -r "$out/$UUID"
+  '';
+  src = fetchurl {
+    url = url;
+    sha256 = sha256;
+  };
+  nativeBuildInputs = [ coreutils unzip zip jq  ];
+}
+
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ac6bd3343a56..d0c6cb7ecd60 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -365,6 +365,8 @@ in
 
   fetchhg = callPackage ../build-support/fetchhg { };
 
+  fetchfirefoxaddon = callPackage ../build-support/fetchfirefoxaddon {};
+
   # `fetchurl' downloads a file from the network.
   fetchurl = if stdenv.buildPlatform != stdenv.hostPlatform
    then buildPackages.fetchurl # No need to do special overrides twice,
