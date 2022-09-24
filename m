From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt6.qtdeclarative: reduce closure size by removing reference to qtbase.dev
Date: Sat, 24 Sep 2022 16:10:22 +0000
Message-ID: <192778.c1257002936@nixpkgs.nixlore.dev>
In-Reply-To: <192778@nixpkgs.nixlore.dev>
References: <192778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192778#issuecomment-1257002936
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

An alternative fix would be:
```diff
diff --git a/pkgs/development/libraries/qt-6/hooks/qtbase-setup-hook.sh b/pkgs/development/libraries/qt-6/hooks/qtbase-setup-hook.sh
index 0ae969e8f8f..e03c80e230b 100644
--- a/pkgs/development/libraries/qt-6/hooks/qtbase-setup-hook.sh
+++ b/pkgs/development/libraries/qt-6/hooks/qtbase-setup-hook.sh
@@ -18,6 +18,9 @@ if [ -z "@debug@" ]; then
     NIX_CFLAGS_COMPILE="${NIX_CFLAGS_COMPILE-}${NIX_CFLAGS_COMPILE:+ }-DQT_NO_DEBUG"
 fi

+# remove references to qtbase.dev in __FILE__ macros
+NIX_CFLAGS_COMPILE="${NIX_CFLAGS_COMPILE-}${NIX_CFLAGS_COMPILE:+ }-fmacro-prefix-map=@dev@=qtbase.dev"
+
 # Integration with CMake:
 # Set the CMake build type corresponding to how qtbase was built.
 if [ -n "@debug@" ]; then
```
But I'm worried about the blast radius.
