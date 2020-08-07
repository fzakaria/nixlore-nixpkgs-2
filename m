From: "eyjhb" <eyjhbb@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] push staging - this is not how it will end up, needs rewrite
Date: Fri, 07 Aug 2020 22:20:29 +0000
Message-ID: <94898.patch.55797064b20e@nixpkgs.nixlore.dev>
In-Reply-To: <94898@nixpkgs.nixlore.dev>
References: <94898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94898/commits/55797064b20e7d050aeb987786d428f039eb04b7
X-GitHub-Login: eyJhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../firefox/enterprise-policies.patch         | 46 +++++++++++++++++++
 .../networking/browsers/firefox/packages.nix  |  7 +++
 pkgs/top-level/all-packages.nix               |  3 ++
 3 files changed, 56 insertions(+)
 create mode 100644 pkgs/applications/networking/browsers/firefox/enterprise-policies.patch

diff --git a/pkgs/applications/networking/browsers/firefox/enterprise-policies.patch b/pkgs/applications/networking/browsers/firefox/enterprise-policies.patch
new file mode 100644
index 000000000000..c3b08a126f25
--- /dev/null
+++ b/pkgs/applications/networking/browsers/firefox/enterprise-policies.patch
@@ -0,0 +1,46 @@
+This patch allows for Firefox to load a policies.json file on a pr. profile basis.
+This means that for each profile in ~/.mozilla/firefox/<profile>, there can be one
+`policies.json` file, which will get parsed/executed when running Firefox with the
+given profile. The reason for this is, to allow to customze your profile with 
+extensions, settings, bookmarks, etc. as can be found here: 
+https://github.com/mozilla/policy-templates/blob/master/README.md
+
+This is meant to be used in conjuction with home-manager, to provide a greater level
+of costomization.
+
+KEEP IN MIND! This opens up for the possibilty to sideload extensions into Firefox, 
+which was dropped at it sometimes cause issues for users + used to sideload maleware.
+https://blog.mozilla.org/addons/2019/10/31/firefox-to-discontinue-sideloaded-extensions/
+This however should not be as big of a issue with Nix users, as the general Firefox is 
+targeted towards both advanced users + novice, whereas Nix will have a tedency towards
+advanced users.
+
+diff --git a/toolkit/components/enterprisepolicies/EnterprisePolicies.js b/toolkit/components/enterprisepolicies/EnterprisePolicies.js
+index b4742ee123..87556bd43a 100644
+--- a/toolkit/components/enterprisepolicies/EnterprisePolicies.js
++++ b/toolkit/components/enterprisepolicies/EnterprisePolicies.js
+@@ -26,6 +26,11 @@ const POLICIES_FILENAME = "policies.json";
+ // When true browser policy is loaded per-user from
+ // /run/user/$UID/appname
+ const PREF_PER_USER_DIR = "toolkit.policies.perUserDir";
++// used to specify where to load the policies from.
++// value of `1` means to use the dir `/run/user/$UID/appname`, whereas
++// a value of `2` will use the profile dir, to load the `policies.json`.
++// `/etc/firefox/policies/policies.json` overrides everything else.
++const PREF_POLICIES_LOADFROM_DIR = "toolkit.policies.loadFrom";
+ // For easy testing, modify the helpers/sample.json file,
+ // and set PREF_ALTERNATE_PATH in firefox.js as:
+ // /your/repo/browser/components/enterprisepolicies/helpers/sample.json
+@@ -490,8 +495,11 @@ class JSONPoliciesProvider {
+ 
+     try {
+       let perUserPath = Services.prefs.getBoolPref(PREF_PER_USER_DIR, false);
+-      if (perUserPath) {
++      let loadFromDir = Services.prefs.getIntPref(PREF_POLICIES_LOADFROM_DIR, 0);
++      if (perUserPath || loadFromDir == 1) {
+         configFile = Services.dirsvc.get("XREUserRunTimeDir", Ci.nsIFile);
++      } else if (loadFromDir == 2) {
++        configFile = Services.dirsvc.get("ProfD", Ci.nsIFile);
+       } else {
+         configFile = Services.dirsvc.get("XREAppDist", Ci.nsIFile);
+       }
diff --git a/pkgs/applications/networking/browsers/firefox/packages.nix b/pkgs/applications/networking/browsers/firefox/packages.nix
index 79391887608c..54ef06b63a78 100644
--- a/pkgs/applications/networking/browsers/firefox/packages.nix
+++ b/pkgs/applications/networking/browsers/firefox/packages.nix
@@ -61,4 +61,11 @@ rec {
       versionKey = "ffversion";
     };
   };
+
+  # apply enterprise-policies.patch so that we can have enterprise policies
+  # on a pr. profile basis, instead of pr. user or global for the installation.
+  # see patch for more information of pros/cons of this patch
+  firefox-policies = firefox.overrideAttrs(old: {
+    patches = old.patches ++ [ ./enterprise-policies.patch ];
+  });
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9efc75240c02..e071f342cf2c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -20806,6 +20806,7 @@ in
   firefox-unwrapped = firefoxPackages.firefox;
   firefox-esr-78-unwrapped = firefoxPackages.firefox-esr-78;
   firefox = wrapFirefox firefox-unwrapped { };
+
   firefox-wayland = wrapFirefox firefox-unwrapped { forceWayland = true; };
   firefox-esr-78 = wrapFirefox firefox-esr-78-unwrapped { };
   firefox-esr = firefox-esr-78;
@@ -20844,6 +20845,8 @@ in
     desktopName = "Firefox DevEdition";
   };
 
+  firefox-policies = wrapFirefox firefoxPackages.firefox-policies { };
+
   flac = callPackage ../applications/audio/flac { };
 
   redoflacs = callPackage ../applications/audio/redoflacs { };
