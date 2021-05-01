From: "Zhaofeng Li" <hello@zhaofeng.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] firefox-pmos-mobile: init at -pmos-2.2.0
Date: Sat, 01 May 2021 03:36:44 +0000
Message-ID: <121356.patch.e7694bd1f06c@nixpkgs.nixlore.dev>
In-Reply-To: <121356@nixpkgs.nixlore.dev>
References: <121356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121356/commits/e7694bd1f06c0328878976e3bd4de9e623822e91
X-GitHub-Login: zhaofengli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../browsers/firefox-pmos-mobile/default.nix  | 70 +++++++++++++++++++
 .../browsers/firefox-pmos-mobile/generate.sh  | 17 +++++
 .../browsers/firefox-pmos-mobile/policies.nix |  2 +
 pkgs/top-level/all-packages.nix               |  2 +
 4 files changed, 91 insertions(+)
 create mode 100644 pkgs/applications/networking/browsers/firefox-pmos-mobile/default.nix
 create mode 100755 pkgs/applications/networking/browsers/firefox-pmos-mobile/generate.sh
 create mode 100644 pkgs/applications/networking/browsers/firefox-pmos-mobile/policies.nix

diff --git a/pkgs/applications/networking/browsers/firefox-pmos-mobile/default.nix b/pkgs/applications/networking/browsers/firefox-pmos-mobile/default.nix
new file mode 100644
index 000000000000..80757c638811
--- /dev/null
+++ b/pkgs/applications/networking/browsers/firefox-pmos-mobile/default.nix
@@ -0,0 +1,70 @@
+{ firefox-unwrapped
+, lib
+, fetchFromGitLab
+, stdenv
+, wrapFirefox
+, firefoxLibName ? "firefox"
+, forceWayland ? true
+, keepHomepage ? true
+}:
+let
+  version = "2.2.0";
+
+  mobile-config-firefox = stdenv.mkDerivation {
+    pname = "mobile-config-firefox";
+    inherit version;
+
+    src = fetchFromGitLab {
+      owner = "postmarketOS";
+      repo = "mobile-config-firefox";
+      rev = version;
+      sha256 = "1kpdx7qs74g4s22ijb4mbx6rr8j2s0lwlknc53gpvpdirv2j9f02";
+    };
+
+    makeFlags = [ "DISTRO=NixOS" ];
+
+    installPhase = ''
+      mkdir $out
+      cp out/home.html $out/
+      cp out/userChrome.css $out/
+      cp src/mobile-config-autoconfig.js $out/
+      cp src/mobile-config-prefs.js $out/
+    '';
+
+    fixupPhase = ''
+      substituteInPlace $out/mobile-config-autoconfig.js \
+        --replace "/etc/mobile-config-firefox/userChrome.css" "$out/userChrome.css"
+    '';
+
+    meta = with lib; {
+      description = "Mobile-friendly Firefox configurations from postmarketOS";
+      homepage = "https://gitlab.com/postmarketOS/mobile-config-firefox";
+      license = licenses.gpl3Plus;
+      maintainers = with maintainers; [ zhaofengli ];
+    };
+  };
+
+  extraPolicies = let
+    source = import ./policies.nix;
+    policies = lib.recursiveUpdate source.policies {
+      Homepage.URL = "${mobile-config-firefox}/home.html";
+    };
+  in assert (lib.assertMsg (source.version == version) "policies.nix is out of date. Run generate.sh to update it.");
+    if keepHomepage then builtins.removeAttrs policies [ "Homepage" ] else policies;
+
+  wrapped = wrapFirefox firefox-unwrapped {
+    version = "${lib.getVersion firefox-unwrapped}-pmos-${version}";
+    inherit forceWayland firefoxLibName extraPolicies;
+
+    waylandDesktopSuffix = "";
+  };
+in wrapped.overrideAttrs (old: {
+  buildCommand = old.buildCommand + ''
+    # Inject default configs with AutoConfig commented out
+    # They are problematic as the AutoConfig file is specified by wrapFirefox
+    sed '/general\.config\.\(filename\|obscure_value\)/ s|^|//|g' < "${mobile-config-firefox}/mobile-config-prefs.js" > "$out/lib/${firefoxLibName}/defaults/pref/mobile-config-prefs.js"
+
+    # Inject forced configs
+    cat "${mobile-config-firefox}/mobile-config-autoconfig.js" >> "$out/lib/${firefoxLibName}/mozilla.cfg"
+  '';
+})
diff --git a/pkgs/applications/networking/browsers/firefox-pmos-mobile/generate.sh b/pkgs/applications/networking/browsers/firefox-pmos-mobile/generate.sh
new file mode 100755
index 000000000000..211fe61213c4
--- /dev/null
+++ b/pkgs/applications/networking/browsers/firefox-pmos-mobile/generate.sh
@@ -0,0 +1,17 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -I nixpkgs=../../../../../ -i bash -p curl
+
+set -euo pipefail
+
+if [ "$#" -ne 1 ] || [[ "$1" == -* ]]; then
+  echo "Pre-downloads the policy and AutoConfig file for mobile-config-firefox."
+  echo "Usage: $0 <git release tag>"
+  exit 1
+fi
+
+SRC_REPO="https://gitlab.com/postmarketOS/mobile-config-firefox/-/raw/$1"
+
+curl "$SRC_REPO/src/policies.json" > policies.json
+echo "# Run generate.sh to update this file" > policies.nix
+nix-instantiate --eval -E "with builtins; fromJSON (readFile ./policies.json) // { version = \"$1\"; }" >> policies.nix
+rm policies.json
diff --git a/pkgs/applications/networking/browsers/firefox-pmos-mobile/policies.nix b/pkgs/applications/networking/browsers/firefox-pmos-mobile/policies.nix
new file mode 100644
index 000000000000..8152d3475f39
--- /dev/null
+++ b/pkgs/applications/networking/browsers/firefox-pmos-mobile/policies.nix
@@ -0,0 +1,2 @@
+# Run generate.sh to update this file
+{ policies = { DisableFirefoxScreenshots = true; DisableFirefoxStudies = true; DisablePocket = true; DisableTelemetry = true; Homepage = { Locked = false; StartPage = "homepage"; URL = "file:///usr/share/mobile-config-firefox/home.html"; }; NewTabPage = false; NoDefaultBookmarks = true; OverrideFirstRunPage = ""; OverridePostUpdatePage = ""; SearchEngines = { Default = "DuckDuckGo"; }; UserMessaging = { ExtensionRecommendations = false; FeatureRecommendations = false; UrlbarInterventions = false; WhatsNew = false; }; }; version = "2.2.0"; }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2a13a4706685..1a090b059b63 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -24360,6 +24360,8 @@ in
     desktopName = "Firefox DevEdition";
   };
 
+  firefox-pmos-mobile = callPackage ../applications/networking/browsers/firefox-pmos-mobile { };
+
   flac = callPackage ../applications/audio/flac { };
 
   redoflacs = callPackage ../applications/audio/redoflacs { };
