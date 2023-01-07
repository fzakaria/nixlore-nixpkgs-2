From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] buildMozillaMach: Provide appstream metadata
Date: Sat, 07 Jan 2023 16:36:52 +0000
Message-ID: <209512.patch.eb1b85f651ef@nixpkgs.nixlore.dev>
In-Reply-To: <209512@nixpkgs.nixlore.dev>
References: <209512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209512/commits/eb1b85f651efeb5449d1381add07a854bf9668f5
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Appstream metadata is provided to allow software centers to display
richer metadata for a package.

The default mach build system doesn't provide this file, but we can
reuse a file the sources, that they provide for their flatpak builds.

Closes: #209116
---
 .../networking/browsers/firefox/common.nix         | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/pkgs/applications/networking/browsers/firefox/common.nix b/pkgs/applications/networking/browsers/firefox/common.nix
index 77e020ff0cea..8dd02ddd8da6 100644
--- a/pkgs/applications/networking/browsers/firefox/common.nix
+++ b/pkgs/applications/networking/browsers/firefox/common.nix
@@ -6,6 +6,8 @@
 , binaryName ? "firefox"
 , application ? "browser"
 , applicationName ? "Mozilla Firefox"
+, appstreamMetadataSourceFile ? "../taskcluster/docker/${pname}-flatpak/${appstreamDistributionName}.appdata.xml.in"
+, appstreamDistributionName ? "org.mozilla.firefox"
 , branding ? null
 , requireSigning ? true
 , allowAddonSideload ? false
@@ -37,6 +39,7 @@ in
 , autoconf
 , cargo
 , dump_syms
+, envsubst
 , makeWrapper
 , mimalloc
 , nodejs
@@ -273,6 +276,7 @@ buildStdenv.mkDerivation {
   nativeBuildInputs = [
     autoconf
     cargo
+    envsubst
     gnum4
     llvmPackagesBuildBuild.bintools
     makeWrapper
@@ -540,6 +544,16 @@ buildStdenv.mkDerivation {
     install -Dvm644 ${distributionIni} $out/lib/${binaryName}/distribution/distribution.ini
     install -Dvm644 ${defaultPrefsFile} $out/lib/${binaryName}/browser/defaults/preferences/nixos-default-prefs.js
 
+  '' + lib.optionalString (appstreamMetadataSourceFile != null && appstreamDistributionName != null) ''
+    # Install appstream metadata
+    mkdir -p $out/share/metainfo
+    # We cannot provide a data for reproducibility reasons
+    substituteInPlace "${appstreamMetadataSourceFile}" \
+      --replace ' date="$DATE"' ""
+    VERSION="${version}" envsubst \
+      < "${appstreamMetadataSourceFile}" \
+      > "$out/share/metainfo/${appstreamDistributionName}.appdata.xml"
+
   '' + lib.optionalString buildStdenv.hostPlatform.isLinux ''
     # Remove SDK cruft. FIXME: move to a separate output?
     rm -rf $out/share/idl $out/include $out/lib/${binaryName}-devel-*
