From: "Atemu" <atemu.main@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] mlterm: indent
Date: Sun, 09 Apr 2023 17:11:20 +0000
Message-ID: <225462.patch.ee9081bca8f2@nixpkgs.nixlore.dev>
In-Reply-To: <225462@nixpkgs.nixlore.dev>
References: <225462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225462/commits/ee9081bca8f207d2c50dc6a1532bdbce83b3ba73
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../terminal-emulators/mlterm/default.nix          | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/applications/terminal-emulators/mlterm/default.nix b/pkgs/applications/terminal-emulators/mlterm/default.nix
index d27e5bec1ac8..056ce58e9933 100644
--- a/pkgs/applications/terminal-emulators/mlterm/default.nix
+++ b/pkgs/applications/terminal-emulators/mlterm/default.nix
@@ -81,15 +81,15 @@ stdenv.mkDerivation rec {
     "--enable-ind" #indic scripts
     "--enable-fribidi" #bidi scripts
     "--with-tools=mlclient,mlconfig,mlcc,mlterm-menu,mlimgloader,registobmp,mlfc"
-     #mlterm-menu and mlconfig depend on enabling gnome.at-spi2-core
-     #and configuring ~/.mlterm/key correctly.
- ] ++ lib.optionals (!stdenv.isDarwin) [
-   "--with-x=yes"
-   "--with-gui=xlib,fb"
+    #mlterm-menu and mlconfig depend on enabling gnome.at-spi2-core
+    #and configuring ~/.mlterm/key correctly.
+  ] ++ lib.optionals (!stdenv.isDarwin) [
+    "--with-x=yes"
+    "--with-gui=xlib,fb"
     "--enable-m17nlib" #character encodings
- ] ++ lib.optionals stdenv.isDarwin [
+  ] ++ lib.optionals stdenv.isDarwin [
     "--with-gui=quartz"
- ] ++ lib.optionals (libssh2 == null) [ " --disable-ssh2" ];
+  ] ++ lib.optionals (libssh2 == null) [ " --disable-ssh2" ];
 
   postInstall = ''
     install -D contrib/icon/mlterm-icon.svg "$out/share/icons/hicolor/scalable/apps/mlterm.svg"
