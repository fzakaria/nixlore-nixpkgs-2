From: "Yureka" <yuka@yuka.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] thunderbird-91: init at 91.0
Date: Mon, 16 Aug 2021 07:14:20 +0000
Message-ID: <134291.patch.c9f62c7d3e9b@nixpkgs.nixlore.dev>
In-Reply-To: <134291@nixpkgs.nixlore.dev>
References: <134291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134291/commits/c9f62c7d3e9bd2d54413abd712bd6e94c2b49303
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/browsers/firefox/common.nix    |  5 ++-
 .../mailreaders/thunderbird/91/default.nix    | 34 +++++++++++++++++++
 .../thunderbird/91/no-buildconfig-90.patch    | 13 +++++++
 .../mailreaders/thunderbird/91/update.nix     |  7 ++++
 .../mailreaders/thunderbird/91/wrapper.nix    | 23 +++++++++++++
 pkgs/top-level/all-packages.nix               | 16 +++++++++
 6 files changed, 95 insertions(+), 3 deletions(-)
 create mode 100644 pkgs/applications/networking/mailreaders/thunderbird/91/default.nix
 create mode 100644 pkgs/applications/networking/mailreaders/thunderbird/91/no-buildconfig-90.patch
 create mode 100644 pkgs/applications/networking/mailreaders/thunderbird/91/update.nix
 create mode 100644 pkgs/applications/networking/mailreaders/thunderbird/91/wrapper.nix

diff --git a/pkgs/applications/networking/browsers/firefox/common.nix b/pkgs/applications/networking/browsers/firefox/common.nix
index 49974849b1a5..916a2da30b71 100644
--- a/pkgs/applications/networking/browsers/firefox/common.nix
+++ b/pkgs/applications/networking/browsers/firefox/common.nix
@@ -1,4 +1,4 @@
-{ pname, ffversion, meta, updateScript ? null
+{ pname, ffversion, meta, updateScript ? null, binaryName ? "firefox", application ? "browser"
 , src, unpackPhase ? null, patches ? []
 , extraNativeBuildInputs ? [], extraConfigureFlags ? [], extraMakeFlags ? [], tests ? [] }:
 
@@ -87,7 +87,6 @@ let
   default-toolkit = if stdenv.isDarwin then "cairo-cocoa"
                     else "cairo-gtk3${lib.optionalString waylandSupport "-wayland"}";
 
-  binaryName = "firefox";
   binaryNameCapitalized = lib.toUpper (lib.substring 0 1 binaryName) + lib.substring 1 (-1) binaryName;
 
   browserName = if stdenv.isDarwin then binaryNameCapitalized else binaryName;
@@ -287,7 +286,7 @@ buildStdenv.mkDerivation ({
   '');
 
   configureFlags = [
-    "--enable-application=browser"
+    "--enable-application=${application}"
     "--with-system-jpeg"
     "--with-system-zlib"
     "--with-system-libevent"
diff --git a/pkgs/applications/networking/mailreaders/thunderbird/91/default.nix b/pkgs/applications/networking/mailreaders/thunderbird/91/default.nix
new file mode 100644
index 000000000000..fbb1911da419
--- /dev/null
+++ b/pkgs/applications/networking/mailreaders/thunderbird/91/default.nix
@@ -0,0 +1,34 @@
+{ stdenv, lib, callPackage, fetchurl }:
+
+callPackage (import ../../../browsers/firefox/common.nix rec {
+  pname = "thunderbird";
+  ffversion = "91.0";
+  application = "comm/mail";
+  binaryName = pname;
+  src = fetchurl {
+    url = "mirror://mozilla/thunderbird/releases/${ffversion}/source/thunderbird-${ffversion}.source.tar.xz";
+    sha512 = "f3fcaff97b37ef41850895e44fbd2f42b0f1cb982542861bef89ef7ee606c6332296d61f666106be9455078933a2844c46bf243b71cc4364d9ff457d9c808a7a";
+  };
+  patches = [
+    ./no-buildconfig-90.patch
+  ];
+
+  meta = with lib; {
+    description = "A full-featured e-mail client";
+    homepage = "https://thunderbird.net/";
+    maintainers = with maintainers; [ eelco lovesegfault pierron vcunat ];
+    platforms = platforms.unix;
+    badPlatforms = platforms.darwin;
+    broken = stdenv.buildPlatform.is32bit; # since Firefox 60, build on 32-bit platforms fails with "out of memory".
+                                           # not in `badPlatforms` because cross-compilation on 64-bit machine might work.
+    license = licenses.mpl20;
+  };
+
+  updateScript = callPackage ./update.nix {
+    attrPath = "thunderbird-unwrapped-91";
+    versionKey = "ffversion";
+  };
+}) {
+  webrtcSupport = false;
+  geolocationSupport = false;
+}
diff --git a/pkgs/applications/networking/mailreaders/thunderbird/91/no-buildconfig-90.patch b/pkgs/applications/networking/mailreaders/thunderbird/91/no-buildconfig-90.patch
new file mode 100644
index 000000000000..c4e29f6355cf
--- /dev/null
+++ b/pkgs/applications/networking/mailreaders/thunderbird/91/no-buildconfig-90.patch
@@ -0,0 +1,13 @@
+Remove about:buildconfig.  If used as-is, it would add unnecessary runtime dependencies.
+--- a/comm/mail/base/jar.mn
++++ b/comm/mail/base/jar.mn
+@@ -119,9 +119,6 @@ messenger.jar:
+ % override chrome://mozapps/content/profile/profileDowngrade.js chrome://messenger/content/profileDowngrade.js
+ % override chrome://mozapps/content/profile/profileDowngrade.xhtml chrome://messenger/content/profileDowngrade.xhtml
+ 
+-*   content/messenger/buildconfig.html              (content/buildconfig.html)
+-% override chrome://global/content/buildconfig.html chrome://messenger/content/buildconfig.html
+-
+ # L10n resources and overrides.
+ % override chrome://mozapps/locale/profile/profileDowngrade.dtd chrome://messenger/locale/profileDowngrade.dtd
+ % override chrome://global/locale/netError.dtd chrome://messenger/locale/netError.dtd
diff --git a/pkgs/applications/networking/mailreaders/thunderbird/91/update.nix b/pkgs/applications/networking/mailreaders/thunderbird/91/update.nix
new file mode 100644
index 000000000000..145f05a8a36b
--- /dev/null
+++ b/pkgs/applications/networking/mailreaders/thunderbird/91/update.nix
@@ -0,0 +1,7 @@
+{ callPackage
+, ...
+}@args:
+
+callPackage ../../../browsers/firefox/update.nix ({
+  baseUrl = "http://archive.mozilla.org/pub/thunderbird/releases/";
+} // (builtins.removeAttrs args ["callPackage"]))
diff --git a/pkgs/applications/networking/mailreaders/thunderbird/91/wrapper.nix b/pkgs/applications/networking/mailreaders/thunderbird/91/wrapper.nix
new file mode 100644
index 000000000000..cbc43442b6a6
--- /dev/null
+++ b/pkgs/applications/networking/mailreaders/thunderbird/91/wrapper.nix
@@ -0,0 +1,23 @@
+{ lib, wrapFirefox, gpgme, gnupg }:
+
+browser:
+args:
+
+(wrapFirefox browser ({
+  firefoxLibName = "thunderbird";
+} // args))
+
+.overrideAttrs (old: {
+  # Thunderbird's native GPG support does not yet support smartcards.
+  # The official upstream recommendation is to configure fall back to gnupg
+  # using the Thunderbird config `mail.openpgp.allow_external_gnupg`
+  # and GPG keys set up; instructions with pictures at:
+  # https://anweshadas.in/how-to-use-yubikey-or-any-gpg-smartcard-in-thunderbird-78/
+  # For that to work out of the box, it requires `gnupg` on PATH and
+  # `gpgme` in `LD_LIBRARY_PATH`; we do this below.
+  buildCommand = old.buildCommand + ''
+    wrapProgram $out/bin/thunderbird \
+      --prefix LD_LIBRARY_PATH ':' "${lib.makeLibraryPath [ gpgme ]}" \
+      --prefix PATH ':' "${lib.makeBinPath [ gnupg ]}"
+  '';
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b3f73841835a..907efe2ea949 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -26759,6 +26759,19 @@ in
     gtk3Support = true;
   };
 
+  thunderbird-91-unwrapped = callPackage ../applications/networking/mailreaders/thunderbird/91 {
+    callPackage = pkgs.newScope {
+      inherit (rustPackages) cargo rustc;
+      libpng = libpng_apng;
+      gnused = gnused_422;
+      inherit (darwin.apple_sdk.frameworks) CoreMedia ExceptionHandling
+                                            Kerberos AVFoundation MediaToolbox
+                                            CoreLocation Foundation AddressBook;
+      inherit (darwin) libobjc;
+    };
+  };
+  thunderbird-91 = wrapThunderbird thunderbird-91-unwrapped { };
+
   thunderbolt = callPackage ../os-specific/linux/thunderbolt {};
 
   thunderbird-bin = thunderbird-bin-78;
@@ -27348,6 +27361,9 @@ in
 
   wrapFirefox = callPackage ../applications/networking/browsers/firefox/wrapper.nix { };
 
+  # Only used for new Thunderbird 91.x
+  wrapThunderbird = callPackage ../applications/networking/mailreaders/thunderbird/91/wrapper.nix { };
+
   wp-cli = callPackage ../development/tools/wp-cli { };
 
   retroArchCores =
