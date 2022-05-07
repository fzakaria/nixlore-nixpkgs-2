From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] reduce wordiness
Date: Sat, 07 May 2022 08:44:41 +0000
Message-ID: <171929.patch.a1bbf3fbc81e@nixpkgs.nixlore.dev>
In-Reply-To: <171929@nixpkgs.nixlore.dev>
References: <171929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171929/commits/a1bbf3fbc81e856bde5bf34c29fccafb38986786
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/browsers/firefox/common.nix             | 10 +++-------
 1 file changed, 3 insertions(+), 7 deletions(-)

diff --git a/pkgs/applications/networking/browsers/firefox/common.nix b/pkgs/applications/networking/browsers/firefox/common.nix
index da6679814cac..b8b3bd45a9b9 100644
--- a/pkgs/applications/networking/browsers/firefox/common.nix
+++ b/pkgs/applications/networking/browsers/firefox/common.nix
@@ -131,16 +131,12 @@ assert stdenv.cc.libc or null != null;
 assert pipewireSupport -> !waylandSupport || !webrtcSupport -> throw "${pname}: pipewireSupport requires both wayland and webrtc support.";
 
 assert !drmSupport -> throw ''
-It appears that you have selected the drmSupport=false option, which
-used to pass the --disable-eme flag to Firefox.  Firefox removed the
-ability to disable DRM (EME) support at compile time in this commit:
+Mozilla silently changed this compile time option to a no-op in 2016
+with this commit:
 
   https://hg.mozilla.org/releases/mozilla-aurora/rev/afc827378c1075c2d849f07f64a4021235a51586
 
-Ever since that commit, Firefox's configuration machinery has silently
-ignored this compile-time flag on x86_64, and produces a compile
-failure on aarch64.  In order to reliably block DRM you must now use
-"Enterprise Policies":
+Your best bet at this point is to use "Enterprise Policies":
 
   https://github.com/mozilla/policy-templates/blob/master/README.md#encryptedmediaextensions
 '';
