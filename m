From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] ltris: enable strictDeps and structuredAttrs
Date: Sun, 13 Dec 2026 10:15:02 +0000
Message-ID: <601775.patch.3e05a6dbf044@nixpkgs.nixlore.dev>
In-Reply-To: <601775@nixpkgs.nixlore.dev>
References: <601775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601775/commits/3e05a6dbf044ee382ba0f9245f020daa87665fbe
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lt/ltris/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/lt/ltris/package.nix b/pkgs/by-name/lt/ltris/package.nix
index 58abf38148b4..fa89ea75a733 100644
--- a/pkgs/by-name/lt/ltris/package.nix
+++ b/pkgs/by-name/lt/ltris/package.nix
@@ -18,6 +18,9 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-SCFQSV+dh7sTnVrxq+xwMDg8N/2z51pF6brWfq15jto=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   buildInputs = [
     sdl2-compat
     SDL2_mixer
@@ -25,6 +28,8 @@ stdenv.mkDerivation (finalAttrs: {
     SDL2_ttf
   ];
 
+  configureFlags = [ "SDL2_CONFIG=${lib.getExe' (lib.getDev sdl2-compat) "sdl2-config"}" ];
+
   hardeningDisable = [ "format" ];
 
   passthru.updateScript = directoryListingUpdater {
