From: "The Hedgehog" <me@thehedgehog.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] espanso: 0.7.3 -> 2.1.8
Date: Tue, 03 Jan 2023 23:20:27 +0000
Message-ID: <208949.patch.1aeffd01a61d@nixpkgs.nixlore.dev>
In-Reply-To: <208949@nixpkgs.nixlore.dev>
References: <208949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208949/commits/1aeffd01a61d748459b2eee3253fd2f2ddb9a229
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../from_md/release-notes/rl-2305.section.xml | 13 ++++++
 .../manual/release-notes/rl-2305.section.md   |  2 +
 pkgs/applications/office/espanso/default.nix  | 40 ++++++++++++++-----
 pkgs/top-level/all-packages.nix               |  1 -
 4 files changed, 45 insertions(+), 11 deletions(-)

diff --git a/nixos/doc/manual/from_md/release-notes/rl-2305.section.xml b/nixos/doc/manual/from_md/release-notes/rl-2305.section.xml
index b4ff52767f63..d1beeea4d184 100644
--- a/nixos/doc/manual/from_md/release-notes/rl-2305.section.xml
+++ b/nixos/doc/manual/from_md/release-notes/rl-2305.section.xml
@@ -270,6 +270,19 @@
           stage-2.
         </para>
       </listitem>
+      <listitem>
+        <para>
+          <literal>espanso</literal> has been updated from 0.7.3 to
+          2.1.8. Therefore, migration steps may need to be performed.
+          See
+          <link xlink:href="https://espanso.org/docs/migration/overview/">the
+          official migration instructions</link> for how to perform
+          these migrations. This also adds the
+          <literal>waylandSupport</literal> flag, which defaults to
+          <literal>true</literal>. If you want X11 support from espanso,
+          you will need to disable this.
+        </para>
+      </listitem>
       <listitem>
         <para>
           The EC2 image module previously detected and activated
diff --git a/nixos/doc/manual/release-notes/rl-2305.section.md b/nixos/doc/manual/release-notes/rl-2305.section.md
index 803e9eb6e434..06906442f413 100644
--- a/nixos/doc/manual/release-notes/rl-2305.section.md
+++ b/nixos/doc/manual/release-notes/rl-2305.section.md
@@ -71,6 +71,8 @@ In addition to numerous new and upgraded packages, this release has the followin
 
 - The EC2 image module previously detected and automatically mounted ext3-formatted instance store devices and partitions in stage-1 (initramfs), storing `/tmp` on the first discovered device. This behaviour, which only catered to very specific use cases and could not be disabled, has been removed. Users relying on this should provide their own implementation, and probably use ext4 and perform the mount in stage-2.
 
+- `espanso` has been updated from 0.7.3 to 2.1.8. Therefore, migration steps may need to be performed. See [the official migration instructions](https://espanso.org/docs/migration/overview/) for how to perform these migrations. This also adds the `waylandSupport` flag, which defaults to `true`. If you want X11 support from espanso, you will need to disable this.
+
 - The EC2 image module previously detected and activated swap-formatted instance store devices and partitions in stage-1 (initramfs). This behaviour has been removed. Users relying on this should provide their own implementation.
 
 - Qt 5.12 and 5.14 have been removed, as the corresponding branches have been EOL upstream for a long time. This affected under 10 packages in nixpkgs, largely unmaintained upstream as well, however, out-of-tree package expressions may need to be updated manually.
diff --git a/pkgs/applications/office/espanso/default.nix b/pkgs/applications/office/espanso/default.nix
index 6b87afd54cf4..45f47f755ff2 100644
--- a/pkgs/applications/office/espanso/default.nix
+++ b/pkgs/applications/office/espanso/default.nix
@@ -1,69 +1,89 @@
 { lib
 , fetchFromGitHub
 , rustPlatform
+, cargo-make
 , pkg-config
 , extra-cmake-modules
+, dbus
 , libX11
 , libXi
 , libXtst
 , libnotify
+, libxkbcommon
 , openssl
 , xclip
 , xdotool
+, setxkbmap
+, wl-clipboard
+, wxGTK32
 , makeWrapper
 , stdenv
 , AppKit
 , Cocoa
 , Foundation
+, waylandSupport ? true,
 }:
 
 rustPlatform.buildRustPackage rec {
   pname = "espanso";
-  version = "0.7.3";
+  version = "2.1.8";
 
   src = fetchFromGitHub {
-    owner = "federico-terzi";
+    owner = "espanso";
     repo = pname;
     rev = "v${version}";
-    sha256 = "1q47r43midkq9574gl8gdv3ylvrnbhdc39rrw4y4yk6jbdf5wwkm";
+    sha256 = "06wzrjdvssixgd9rnrv4cscbfiyvp5pjpnrih48r0ral3pj2hdg5";
   };
 
-  cargoSha256 = "0ba5skn5s6qh0blf6bvivzvqc2l8v488l9n3x98pmf6nygrikfdb";
+  cargoSha256 = "sha256-U2ccF7DM16TtX3Kc4w4iNV4WsswHJ0FpO3+sWCL1Li8=";
 
   nativeBuildInputs = [
     extra-cmake-modules
     pkg-config
     makeWrapper
+    cargo-make
+    wxGTK32
   ];
 
+  NO_X11 = lib.optionals waylandSupport "true";
+
   buildInputs = [
-    libX11
-    libXtst
     libXi
-    libnotify
-    xclip
+    libXtst
     openssl
   ] ++ lib.optionals stdenv.isLinux [
+    dbus
+    libnotify
+    libX11
+    libxkbcommon
+    xclip
     xdotool
+    wxGTK32
   ] ++ lib.optionals stdenv.isDarwin [
     AppKit
     Cocoa
     Foundation
+  ] ++ lib.optionals waylandSupport [
+    wl-clipboard
   ];
 
   # Some tests require networking
   doCheck = false;
 
+  preBuild = lib.optionalString waylandSupport ''
+    export NO_X11=true
+  '';
+
   postInstall = ''
     wrapProgram $out/bin/espanso \
-      --prefix PATH : ${lib.makeBinPath [ libnotify xclip ]}
+      --prefix PATH : ${lib.makeBinPath [ libnotify xclip wl-clipboard setxkbmap ]}
   '';
 
   meta = with lib; {
     description = "Cross-platform Text Expander written in Rust";
     homepage = "https://espanso.org";
     license = licenses.gpl3Plus;
-    maintainers = with maintainers; [ kimat ];
+    maintainers = with maintainers; [ kimat thehedgeh0g ];
     platforms = platforms.unix;
 
     longDescription = ''
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index becb9421f914..48883ca429ee 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4442,7 +4442,6 @@ with pkgs;
 
   espanso = callPackage ../applications/office/espanso {
     inherit (darwin.apple_sdk.frameworks) AppKit Cocoa Foundation;
-    openssl = openssl_1_1;
   };
 
   esphome = callPackage ../tools/misc/esphome { };
