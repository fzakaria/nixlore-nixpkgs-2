From: "Filip Brcic" <brcha@yandex.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] davinci-resolve: fix when QT_PLUGIN_PATH already exists in the env
Date: Mon, 19 Dec 2022 21:58:37 +0000
Message-ID: <206930.patch.543fe428d29e@nixpkgs.nixlore.dev>
In-Reply-To: <206930@nixpkgs.nixlore.dev>
References: <206930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206930/commits/543fe428d29e14055975d1e19f63dc3e4c084f72
X-GitHub-Login: brcha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/davinci-resolve/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/video/davinci-resolve/default.nix b/pkgs/applications/video/davinci-resolve/default.nix
index f931e905127f..d46bb2891be7 100644
--- a/pkgs/applications/video/davinci-resolve/default.nix
+++ b/pkgs/applications/video/davinci-resolve/default.nix
@@ -166,6 +166,7 @@ buildFHSUserEnv {
     writeText "davinci-wrapper"
     ''
     export QT_XKB_CONFIG_ROOT="${xkeyboard_config}/share/X11/xkb"
+    export QT_PLUGIN_PATH="${davinci}/libs/plugins:$QT_PLUGIN_PATH"
     export LD_LIBRARY_PATH=$LD_LIBRARY_PATH:${davinci}/libs
     ${davinci}/bin/resolve
     ''
