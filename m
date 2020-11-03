From: =?utf-8?q?Dominik_Xaver_H=C3=B6rl?= <hoe.dom@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] tor-browser-bundle-bin: force installation of noscript via policies
Date: Tue, 03 Nov 2020 12:38:46 +0000
Message-ID: <102622.patch.15f911032c08@nixpkgs.nixlore.dev>
In-Reply-To: <102622@nixpkgs.nixlore.dev>
References: <102622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102622/commits/15f911032c08a480f0f6f92fc76bb3381a9b06ea
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../browsers/tor-browser-bundle-bin/default.nix | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/pkgs/applications/networking/browsers/tor-browser-bundle-bin/default.nix b/pkgs/applications/networking/browsers/tor-browser-bundle-bin/default.nix
index ac309b026a11..c017a081b32f 100644
--- a/pkgs/applications/networking/browsers/tor-browser-bundle-bin/default.nix
+++ b/pkgs/applications/networking/browsers/tor-browser-bundle-bin/default.nix
@@ -1,6 +1,7 @@
 { stdenv
 , fetchurl
 , makeDesktopItem
+, writeText
 
 # Common run-time dependencies
 , zlib
@@ -106,6 +107,19 @@ let
       sha256 = "sha256-EanW2Q8TtCPY5FSp8zfgBXMte9+RfKE24fu8ROtArK0=";
     };
   };
+
+  policiesJson = writeText "policies.json" (builtins.toJSON enterprisePolicies);
+
+  enterprisePolicies.policies = {
+    ExtensionSettings = {
+      "${noScriptId}" = {
+        installation_mode = "force_installed";
+        install_url = "${builtins.placeholder "out"}/share/tor-browser/TorBrowser/Data/Browser/profile.default/extensions/${noScriptId}.xpi";
+      };
+    };
+  };
+
+  noScriptId = "{73a6fe31-595d-460b-a920-fcc0f8843232}";
 in
 stdenv.mkDerivation rec {
   pname = "tor-browser-bundle-bin";
@@ -168,6 +182,9 @@ stdenv.mkDerivation rec {
     sed -i TorBrowser/Data/Tor/torrc-defaults \
         -e "s|\(ClientTransportPlugin snowflake\) exec|\1 exec $interp|"
 
+    # Set up enterprise policies
+    mkdir -p distribution
+    cp ${policiesJson} distribution/policies.json
 
     # Prepare for autoconfig.
     #
