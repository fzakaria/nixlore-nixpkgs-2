From: "Timothy DeHerrera" <tim@nrdxp.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] qutebrowser(fix): lock runtime QT plugins
Date: Sun, 30 Apr 2023 17:02:20 +0000
Message-ID: <229149.patch.b094d6aea7d5@nixpkgs.nixlore.dev>
In-Reply-To: <229149@nixpkgs.nixlore.dev>
References: <229149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229149/commits/b094d6aea7d50b16e5631d5701ccd2819087164f
X-GitHub-Login: nrdxp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/browsers/qutebrowser/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/networking/browsers/qutebrowser/default.nix b/pkgs/applications/networking/browsers/qutebrowser/default.nix
index c7c2b3672ec9..34e35f131099 100644
--- a/pkgs/applications/networking/browsers/qutebrowser/default.nix
+++ b/pkgs/applications/networking/browsers/qutebrowser/default.nix
@@ -101,6 +101,8 @@ python3.pkgs.buildPythonApplication {
   in
     ''
     makeWrapperArgs+=(
+      # Force the app to use QT_PLUGIN_PATH values from wrapper
+      --unset QT_PLUGIN_PATH
       "''${qtWrapperArgs[@]}"
       ${lib.optionalString pipewireSupport ''--prefix LD_LIBRARY_PATH : ${libPath}''}
       ${lib.optionalString (enableVulkan) ''
