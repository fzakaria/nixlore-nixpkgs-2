From: "Ivan Kozik" <ivan@ludios.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 34/64] treewide: fix misspellings of "existence"
Date: Thu, 12 May 2022 06:18:07 +0000
Message-ID: <172663.patch.13bd7df2d968@nixpkgs.nixlore.dev>
In-Reply-To: <172663@nixpkgs.nixlore.dev>
References: <172663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172663/commits/13bd7df2d96811d51997ab9fde64ae590d24d14b
X-GitHub-Login: ivan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/systems/default.nix                                  | 2 +-
 pkgs/applications/video/kodi/build-kodi-binary-addon.nix | 2 +-
 pkgs/os-specific/linux/uclibc/default.nix                | 2 +-
 pkgs/servers/home-assistant/default.nix                  | 2 +-
 4 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/lib/systems/default.nix b/lib/systems/default.nix
index 7ddd5b8a5812..4ff6f8ae1240 100644
--- a/lib/systems/default.nix
+++ b/lib/systems/default.nix
@@ -51,7 +51,7 @@ rec {
       linker =
         /**/ if final.useLLVM or false      then "lld"
         else if final.isDarwin              then "cctools"
-        # "bfd" and "gold" both come from GNU binutils. The existance of Gold
+        # "bfd" and "gold" both come from GNU binutils. The existence of Gold
         # is why we use the more obscure "bfd" and not "binutils" for this
         # choice.
         else                                     "bfd";
diff --git a/pkgs/applications/video/kodi/build-kodi-binary-addon.nix b/pkgs/applications/video/kodi/build-kodi-binary-addon.nix
index d1eb38cd0bd4..f28e66d68f75 100644
--- a/pkgs/applications/video/kodi/build-kodi-binary-addon.nix
+++ b/pkgs/applications/video/kodi/build-kodi-binary-addon.nix
@@ -22,7 +22,7 @@ toKodiAddon (stdenv.mkDerivation ({
     "-DOVERRIDE_PATHS=1"
   ] ++ extraCMakeFlags;
 
-  # kodi checks for addon .so libs existance in the addon folder (share/...)
+  # kodi checks for addon .so libs existence in the addon folder (share/...)
   # and the non-wrapped kodi lib/... folder before even trying to dlopen
   # them. Symlinking .so, as setting LD_LIBRARY_PATH is of no use
   installPhase = let n = namespace; in ''
diff --git a/pkgs/os-specific/linux/uclibc/default.nix b/pkgs/os-specific/linux/uclibc/default.nix
index 1d4166e4083d..36e0b8e8b595 100644
--- a/pkgs/os-specific/linux/uclibc/default.nix
+++ b/pkgs/os-specific/linux/uclibc/default.nix
@@ -103,7 +103,7 @@ stdenv.mkDerivation {
   '';
 
   passthru = {
-    # Derivations may check for the existance of this attribute, to know what to link to.
+    # Derivations may check for the existence of this attribute, to know what to link to.
     libiconv = libiconvReal;
   };
 
diff --git a/pkgs/servers/home-assistant/default.nix b/pkgs/servers/home-assistant/default.nix
index 7e47140a27bc..26b35fac4514 100644
--- a/pkgs/servers/home-assistant/default.nix
+++ b/pkgs/servers/home-assistant/default.nix
@@ -326,7 +326,7 @@ in python.pkgs.buildPythonApplication rec {
   preCheck = ''
     export HOME="$TEMPDIR"
 
-    # the tests require the existance of a media dir
+    # the tests require the existence of a media dir
     mkdir /build/media
 
     # put ping binary into PATH, e.g. for wake_on_lan tests
