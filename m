From: "Lancelot SIX" <lsix@lancelotsix.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] skypeforlinux: 8.75.0.140 -> 8.77.0.97
Date: Mon, 08 Nov 2021 18:10:28 +0000
Message-ID: <145094.patch.eac01391ecf0@nixpkgs.nixlore.dev>
In-Reply-To: <145094@nixpkgs.nixlore.dev>
References: <145094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145094/commits/eac01391ecf012b0eb1f489904c548736439efba
X-GitHub-Login: oldaccountdeadname
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In addition to the SHA and version update, an extra required dependency on
libxshmfence is added.
---
 .../networking/instant-messengers/skypeforlinux/default.nix  | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/skypeforlinux/default.nix b/pkgs/applications/networking/instant-messengers/skypeforlinux/default.nix
index 8caafdd57624..12464b8ac239 100644
--- a/pkgs/applications/networking/instant-messengers/skypeforlinux/default.nix
+++ b/pkgs/applications/networking/instant-messengers/skypeforlinux/default.nix
@@ -7,7 +7,7 @@ let
 
   # Please keep the version x.y.0.z and do not update to x.y.76.z because the
   # source of the latter disappears much faster.
-  version = "8.69.0.77";
+  version = "8.77.0.97";
 
   rpath = lib.makeLibraryPath [
     alsaLib
@@ -55,6 +55,7 @@ let
     xorg.libXi
     xorg.libXrandr
     xorg.libXrender
+    xorg.libxshmfence
     xorg.libXtst
     xorg.libXScrnSaver
     xorg.libxcb
@@ -68,7 +69,7 @@ let
           "https://mirror.cs.uchicago.edu/skype/pool/main/s/skypeforlinux/skypeforlinux_${version}_amd64.deb"
           "https://web.archive.org/web/https://repo.skype.com/deb/pool/main/s/skypeforlinux/skypeforlinux_${version}_amd64.deb"
         ];
-        sha256 = "PaqlPp+BRS0cH7XI4x1/5HqYti63rQThmTtPaghIQH0=";
+        sha256 = "sha256-0u1fpKJrsEgbvTwdkqJZ/SwCRDmJwEi9IXHbMmY8MJI=";
       }
     else
       throw "Skype for linux is not supported on ${stdenv.hostPlatform.system}";
