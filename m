From: "Kirill Radzikhovskyy" <kirillrdy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] plausible: older npm fixup, darwin build, strip causes cachex to fail
Date: Thu, 09 Mar 2023 01:01:17 +0000
Message-ID: <220246.patch.d7ad5580d7bb@nixpkgs.nixlore.dev>
In-Reply-To: <220246@nixpkgs.nixlore.dev>
References: <220246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220246/commits/d7ad5580d7bbfe0bf50041d1e034b610eebf99ee
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/web-apps/plausible/default.nix | 4 ++++
 pkgs/top-level/all-packages.nix             | 2 +-
 2 files changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/servers/web-apps/plausible/default.nix b/pkgs/servers/web-apps/plausible/default.nix
index c93f01fa8f5b..999fe57b5044 100644
--- a/pkgs/servers/web-apps/plausible/default.nix
+++ b/pkgs/servers/web-apps/plausible/default.nix
@@ -49,12 +49,16 @@ beamPackages.mixRelease {
 
   nativeBuildInputs = [ nodejs ];
 
+  # https://github.com/whitfin/cachex/issues/205
+  stripDebug = false;
+
   passthru = {
     tests = { inherit (nixosTests) plausible; };
     updateScript = ./update.sh;
   };
 
   postBuild = ''
+    export HOME=$TMPDIR
     export NODE_OPTIONS=--openssl-legacy-provider # required for webpack compatibility with OpenSSL 3 (https://github.com/webpack/webpack/issues/14532)
     ln -sf ${yarnDeps}/node_modules assets/node_modules
     npm run deploy --prefix ./assets
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c475a781e22d..ecf308dc1fd5 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3573,7 +3573,7 @@ with pkgs;
 
   play-with-mpv = callPackage ../tools/video/play-with-mpv { };
 
-  plausible = callPackage ../servers/web-apps/plausible { };
+  plausible = callPackage ../servers/web-apps/plausible { nodejs = nodejs-16_x; };
 
   pam-reattach = callPackage ../os-specific/darwin/pam-reattach { };
 
