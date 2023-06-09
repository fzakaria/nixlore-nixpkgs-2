From: "Andrew Marshall" <andrew@johnandrewmarshall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] firefox: support unsigned extensions in wrapper
Date: Fri, 09 Jun 2023 22:05:32 +0000
Message-ID: <236933.patch.f2c004acb490@nixpkgs.nixlore.dev>
In-Reply-To: <236933@nixpkgs.nixlore.dev>
References: <236933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236933/commits/f2c004acb49080c5ba897f5c975f3c6e18fa2cf2
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A similar technique is done by [Arch][1], [Debian][2], [Fedora][3],
[Gentoo][4], and probably others.

Since we are only using the `app` scope, not the `system` one, don’t use
it to minimize the expansion of allowed unsigned extension paths.

Since we can now have unsigned addons in `nixExtensions` with Firefox
release builds, remove various assertions around scenarios where they
would previously not work.

The addons *must* be in `../lib/firefox/browser/extensions` relative to
the firefox exe. So do some dance to ensure the `install_url` is correct
in the policy.

Discovering the required path by code-diving was…less than successful as
there is a lot of indirection in the handling in FF source. Instead, the
browser toolbox was used to inspect the value of
`lazy.XPIInternal.XPIStates.locations()`.

See comments in code for some more elaboration.

[1]: https://gitlab.archlinux.org/archlinux/packaging/packages/firefox/-/blob/29ab50162f4a89d281b9f0a0fb9e2ebce496e4ac/PKGBUILD#L120
[2]: https://salsa.debian.org/mozilla-team/firefox/-/blob/90a0107053660c575fa432615830dedf8c9b7e13/debian/browser.mozconfig.in#L30
[3]: https://src.fedoraproject.org/rpms/firefox/blob/e9c16e2628afd9e0d7f0962228bec7b0f56172d4/f/firefox-mozconfig#_16
[4]: https://gitweb.gentoo.org/repo/gentoo.git/tree/www-client/firefox/firefox-114.0.ebuild?id=0faf645c97c0d979fb10cb92e0d7e5980ffb1ea6#n815
---
 .../networking/browsers/firefox/common.nix    |  2 ++
 .../networking/browsers/firefox/wrapper.nix   | 24 ++++++++++---------
 2 files changed, 15 insertions(+), 11 deletions(-)

diff --git a/pkgs/applications/networking/browsers/firefox/common.nix b/pkgs/applications/networking/browsers/firefox/common.nix
index ae7223ec721b..34681ac5a5ab 100644
--- a/pkgs/applications/networking/browsers/firefox/common.nix
+++ b/pkgs/applications/networking/browsers/firefox/common.nix
@@ -364,6 +364,7 @@ buildStdenv.mkDerivation ({
   configurePlatforms = [ ];
 
   configureFlags = [
+    "--allow-addon-sideload"
     "--disable-tests"
     "--disable-updater"
     "--enable-application=${application}"
@@ -381,6 +382,7 @@ buildStdenv.mkDerivation ({
     "--with-system-png" # needs APNG support
     "--with-system-webp"
     "--with-system-zlib"
+    "--with-unsigned-addon-scopes=app"
     "--with-wasi-sysroot=${wasiSysRoot}"
     # for firefox, host is buildPlatform, target is hostPlatform
     "--host=${buildStdenv.buildPlatform.config}"
diff --git a/pkgs/applications/networking/browsers/firefox/wrapper.nix b/pkgs/applications/networking/browsers/firefox/wrapper.nix
index 18a418b5dbfb..ccc956dee714 100644
--- a/pkgs/applications/networking/browsers/firefox/wrapper.nix
+++ b/pkgs/applications/networking/browsers/firefox/wrapper.nix
@@ -102,15 +102,10 @@ let
 
       nameArray = builtins.map(a: a.name) (lib.optionals usesNixExtensions nixExtensions);
 
-      requiresSigning = browser ? MOZ_REQUIRE_SIGNING
-                     -> toString browser.MOZ_REQUIRE_SIGNING != "";
-
       # Check that every extension has a unqiue .name attribute
       # and an extid attribute
       extensions = if nameArray != (lib.unique nameArray) then
         throw "Firefox addon name needs to be unique"
-      else if requiresSigning && !lib.hasSuffix "esr" browser.name then
-        throw "Nix addons are only supported without signature enforcement (eg. Firefox ESR)"
       else builtins.map (a:
         if ! (builtins.hasAttr "extid" a) then
         throw "nixExtensions has an invalid entry. Missing extid attribute. Please use fetchfirefoxaddon"
@@ -133,7 +128,10 @@ let
             ret // {
               "${e.extid}" = {
                 installation_mode = "allowed";
-                install_url = "file://${e.outPath}/${e.extid}.xpi";
+                # We use a placeholder for a non-existent output so it does
+                # *not* get replaced in this build, and we can manually replace
+                # it later with the wrapper’s output path.
+                install_url = "file://${placeholder "ext_install_url"}/${e.extid}.xpi";
               };
             }
           ) {} extensions;
@@ -148,11 +146,9 @@ let
       mozillaCfg = ''
         // First line must be a comment
 
-        // Disables addon signature checking
-        // to be able to install addons that do not have an extid
-        // Security is maintained because only user whitelisted addons
-        // with a checksum can be installed
-        ${ lib.optionalString usesNixExtensions ''lockPref("xpinstall.signatures.required", false)'' };
+        // The “app” scope (SCOPE_APPLICATION) is 4; the upstream default is
+        // 15, so 15 ^ 4 = 11. This allows app-scope addons to be auto-enabled.
+        pref("extensions.autoDisableScopes", 11);
       '';
 
       #############################
@@ -355,6 +351,7 @@ let
         POL_PATH="$out/lib/${libName}/distribution/policies.json"
         rm -f "$POL_PATH"
         cat ${policiesJson} >> "$POL_PATH"
+        substituteInPlace "$POL_PATH" --replace ${placeholder "ext_install_url"} ${placeholder "out"}
 
         extraPoliciesFiles=(${builtins.toString extraPoliciesFiles})
         for extraPoliciesFile in "''${extraPoliciesFiles[@]}"; do
@@ -381,6 +378,11 @@ let
         ${extraPrefs}
         EOF
 
+        mkdir -p "$out/lib/${libName}/browser/extensions"
+        ${lib.concatMapStrings (ext: ''
+          ln -s ${ext}/${ext.extid}.xpi "$out/lib/${libName}/browser/extensions"
+        '') extensions}
+
         #############################
         #                           #
         #   END EXTRA PREF CHANGES  #
