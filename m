From: "tanshihaj" <tanshihaj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Issue with qtbase build on darwin-aarch64
Date: Sun, 07 Aug 2022 08:39:12 +0000
Message-ID: <185521.c1207359139@nixpkgs.nixlore.dev>
In-Reply-To: <185521@nixpkgs.nixlore.dev>
References: <185521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/185521#issuecomment-1207359139
X-GitHub-Login: tanshihaj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After reverting https://github.com/NixOS/nixpkgs/commit/9cc292055888b2f8eb75f99b70cf17c3334b33a6 and fixing patch like this:
```diff
diff --git a/pkgs/development/libraries/qt-5/5.15/qtbase.patch.d/0001-qtbase-mkspecs-mac.patch b/pkgs/development/libraries/qt-5/5.15/qtbase.patch.d/0001-qtbase-mkspecs-mac.patch
index c0b78a67cac..d3869803add 100644
--- a/pkgs/development/libraries/qt-5/5.15/qtbase.patch.d/0001-qtbase-mkspecs-mac.patch
+++ b/pkgs/development/libraries/qt-5/5.15/qtbase.patch.d/0001-qtbase-mkspecs-mac.patch
@@ -311,7 +311,7 @@ index e3534561a5..3b01424e67 100644
 diff --git a/mkspecs/features/mac/sdk.mk b/mkspecs/features/mac/sdk.mk
 --- a/mkspecs/features/mac/sdk.mk
 +++ b/mkspecs/features/mac/sdk.mk
-@@ -1,25 +0,0 @@
+@@ -1,27 +0,0 @@
 -
 -ifeq ($(QT_MAC_SDK_NO_VERSION_CHECK),)
 -    CHECK_SDK_COMMAND = /usr/bin/xcrun --sdk $(EXPORT_QMAKE_MAC_SDK) -show-sdk-version 2>/dev/null
```

qtbase builds on my computer.
