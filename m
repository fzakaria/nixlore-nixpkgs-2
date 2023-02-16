From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bitwarden: build from source
Date: Thu, 16 Feb 2023 00:00:24 +0000
Message-ID: <212712.c1432252003@nixpkgs.nixlore.dev>
In-Reply-To: <212712@nixpkgs.nixlore.dev>
References: <212712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212712#issuecomment-1432252003
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@NickCao FYI I have updated and now feel this is good-to-go.

- Rebased off latest master (there were conflicts, plus the base was getting stale).
- The tests were actually not passing before, a missing `-e` on the `bash` call was hiding the error (this was the reason I asked to hold-off on merging). The underlying issue was some missing `export -f`.
- Unfortunately, one of the tests is flaky, I cannot get it to pass and it fails with different errors depending on the run. This seems to be a problem with gnome-keyring in the sandbox (?) in general, as gnome-keyring’s tests are also disabled in nixpkgs. As such, I have patched out just this one test so any others still run. Not happy about having to skip a test, but I can’t figure out what it wants.
- In order to get the tests to pass, had to add a param to gnome-keyring to skip substituting with the wrapped daemon, as the setuid wrapper created by NixOS is not present in the sandbox.
- A new Bitwarden release has happened, and I’ve updated to it. The Node modules now include argon2 that requires a node-gyp build that requires Python, so I’ve added python3 as a build dep.

The diff from before (since force push will also include the rebase off master)
```diff
diff --git a/pkgs/desktops/gnome/core/gnome-keyring/default.nix b/pkgs/desktops/gnome/core/gnome-keyring/default.nix
index 877b99748ec..8ab159f851d 100644
--- a/pkgs/desktops/gnome/core/gnome-keyring/default.nix
+++ b/pkgs/desktops/gnome/core/gnome-keyring/default.nix
@@ -19,6 +19,7 @@
 , docbook-xsl-nons
 , docbook_xml_dtd_43
 , gnome
+, useWrappedDaemon ? true
 }:
 
 stdenv.mkDerivation rec {
@@ -78,7 +79,7 @@ stdenv.mkDerivation rec {
   '';
 
   # Use wrapped gnome-keyring-daemon with cap_ipc_lock=ep
-  postFixup = ''
+  postFixup = lib.optional useWrappedDaemon ''
     files=($out/etc/xdg/autostart/* $out/share/dbus-1/services/*)
 
     for file in ''${files[*]}; do
diff --git a/pkgs/tools/security/bitwarden/default.nix b/pkgs/tools/security/bitwarden/default.nix
index b6ae860718f..02916f9eab7 100644
--- a/pkgs/tools/security/bitwarden/default.nix
+++ b/pkgs/tools/security/bitwarden/default.nix
@@ -4,6 +4,7 @@
 , electron
 , fetchFromGitHub
 , glib
+, gnome
 , gtk3
 , jq
 , libsecret
@@ -12,6 +13,7 @@
 , moreutils
 , nodejs-16_x
 , pkg-config
+, python3
 , rustPlatform
 , wrapGAppsHook
 }:
@@ -20,19 +22,25 @@ let
   common = import ./common.nix { inherit lib makeDesktopItem; };
   buildNpmPackage' = buildNpmPackage.override { nodejs = nodejs-16_x; };
 
-  version = "2023.1.1";
+  version = "2023.2.0";
   src = fetchFromGitHub {
     owner = "bitwarden";
     repo = "clients";
     rev = "desktop-v${version}";
-    sha256 = "YEHPDUa0BK8dtaIeWv2kICj6IZIOXUG13mCRzRk80ZY=";
+    sha256 = "/k2r+TikxVGlz8cnOq5zF3oUYw4zj31vDAD7OQFQlC4=";
   };
 
+  patches = [
+    ./remove-flaky-tests.patch
+  ];
+
   desktop-native = rustPlatform.buildRustPackage rec {
     pname = "bitwarden-desktop-native";
-    inherit src version;
+    inherit src version patches;
     sourceRoot = "source/apps/desktop/desktop_native";
-    cargoSha256 = "qSpLMYwFtE7BDVcUm7ycpKnfJSvlAUGL2KFoaSjREBM=";
+    cargoSha256 = "sha256-zLftfmWYYUAaMvIT21qhVsHzxnNdQhFBH0fRBwVduAc=";
+
+    patchFlags = [ "-p4" ];
 
     nativeBuildInputs = [
       pkg-config
@@ -47,14 +55,17 @@ let
 
     nativeCheckInputs = [
       dbus
+      (gnome.gnome-keyring.override { useWrappedDaemon = false; })
     ];
 
     checkPhase = ''
       runHook preCheck
-      export -f cargoCheckHook runHook
+
+      export HOME=$(mktemp -d)
+      export -f cargoCheckHook runHook _eval _callImplicitHook
       dbus-run-session \
         --config-file=${dbus}/share/dbus-1/session.conf \
-        -- bash -c cargoCheckHook
+        -- bash -e -c cargoCheckHook
       runHook postCheck
     '';
   };
@@ -63,11 +74,11 @@ in
 
 buildNpmPackage' {
   pname = "bitwarden-desktop";
-  inherit src version;
+  inherit src version patches;
 
   makeCacheWritable = true;
   npmBuildFlags = "--workspace apps/desktop";
-  npmDepsHash = "sha256-qDKs0P593cLnbBGPb3VCuAw0fCjVusF1dt4xCxh6BRo=";
+  npmDepsHash = "sha256-aFjN1S0+lhHjK3VSYfx0F5X8wSJwRRr6zQpPGt2VpxE=";
 
   ELECTRON_SKIP_BINARY_DOWNLOAD = "1";
 
@@ -75,6 +86,7 @@ buildNpmPackage' {
     jq
     makeWrapper
     moreutils
+    python3
   ];
 
   preBuild = ''
diff --git a/pkgs/tools/security/bitwarden/remove-flaky-tests.patch b/pkgs/tools/security/bitwarden/remove-flaky-tests.patch
new file mode 100644
index 00000000000..051d9bc6000
--- /dev/null
+++ b/pkgs/tools/security/bitwarden/remove-flaky-tests.patch
@@ -0,0 +1,27 @@
+diff --git a/apps/desktop/desktop_native/src/password/unix.rs b/apps/desktop/desktop_native/src/password/unix.rs
+index fa808613d..b8f252d3f 100644
+--- a/apps/desktop/desktop_native/src/password/unix.rs
++++ b/apps/desktop/desktop_native/src/password/unix.rs
+@@ -64,22 +64,6 @@ fn build_attributes<'a>(service: &'a str, account: &'a str) -> HashMap<&'a str,
+ mod tests {
+     use super::*;
+ 
+-    #[test]
+-    fn test() {
+-        scopeguard::defer!(delete_password("BitwardenTest", "BitwardenTest").unwrap_or({}););
+-        set_password("BitwardenTest", "BitwardenTest", "Random").unwrap();
+-        assert_eq!(
+-            "Random",
+-            get_password("BitwardenTest", "BitwardenTest").unwrap()
+-        );
+-        delete_password("BitwardenTest", "BitwardenTest").unwrap();
+-
+-        // Ensure password is deleted
+-        match get_password("BitwardenTest", "BitwardenTest") {
+-            Ok(_) => panic!("Got a result"),
+-            Err(e) => assert_eq!("No password found", e.to_string()),
+-        }
+-    }
+ 
+     #[test]
+     fn test_error_no_password() {
```
