From: "faukah" <fau@faukah.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] baresip: run installCheckPhase, drop modules from installCheckPhase that have been removed upstream
Date: Sun, 13 Dec 2026 12:56:52 +0000
Message-ID: <601841.patch.ed36fd977d6c@nixpkgs.nixlore.dev>
In-Reply-To: <601841@nixpkgs.nixlore.dev>
References: <601841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601841/commits/ed36fd977d6c7f98c7d288685d98fa0e6e1d2878
X-GitHub-Login: faukah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: faukah <fau@faukah.com>
Change-Id: I3f4893c41a57c8e90945eb7aeb986c0c6a6a6964
---
 pkgs/by-name/ba/baresip/package.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ba/baresip/package.nix b/pkgs/by-name/ba/baresip/package.nix
index c481fce435c5..9cb6efdbc847 100644
--- a/pkgs/by-name/ba/baresip/package.nix
+++ b/pkgs/by-name/ba/baresip/package.nix
@@ -115,6 +115,8 @@ stdenv.mkDerivation (finalAttrs: {
     -D__need_timeval -D__need_timespec -D__need_time_t
   '';
 
+  doInstallCheck = true;
+
   # CMake feature detection is prone to breakage between upgrades:
   # spot-check that the optional modules we care about were compiled
   installCheckPhase = ''
@@ -136,13 +138,11 @@ stdenv.mkDerivation (finalAttrs: {
       "ctrl_tcp"
       "debug_cmd"
       "dtls_srtp"
-      "ebuacip"
       "echo"
       "evdev"
       "fakevideo"
       "g711"
       "g722"
-      "g726"
       "gst"
       "gtk"
       "httpd"
@@ -152,7 +152,6 @@ stdenv.mkDerivation (finalAttrs: {
       "menu"
       "mixausrc"
       "mixminus"
-      "multicast"
       "mwi"
       "natpmp"
       "netroam"
