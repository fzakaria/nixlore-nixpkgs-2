From: "rewine" <luhongxu@deepin.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] qtbase-setup-hook: don't use envBuildHostHooks
Date: Sun, 26 Mar 2023 16:10:42 +0000
Message-ID: <223271.patch.df8475e78608@nixpkgs.nixlore.dev>
In-Reply-To: <223271@nixpkgs.nixlore.dev>
References: <223271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223271/commits/df8475e7860873715b789d1d1602880fab38b296
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/qt-6/hooks/qtbase-setup-hook.sh | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/qt-6/hooks/qtbase-setup-hook.sh b/pkgs/development/libraries/qt-6/hooks/qtbase-setup-hook.sh
index 0b518ac20f74..9bc68e6cd3d6 100644
--- a/pkgs/development/libraries/qt-6/hooks/qtbase-setup-hook.sh
+++ b/pkgs/development/libraries/qt-6/hooks/qtbase-setup-hook.sh
@@ -61,7 +61,7 @@ else # Only set up Qt once.
             QTTOOLSPATH="${QTTOOLSPATH}${QTTOOLSPATH:+:}$1/libexec"
         fi
     }
-    envBuildHostHooks+=(qtToolsHook)
+    addEnvHooks "$hostOffset" qtToolsHook
 
     postPatchMkspecs() {
         # Prevent this hook from running multiple times
