From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qt6's lrelease and friends look in the wrong place for binaries
Date: Tue, 22 Nov 2022 04:21:40 +0000
Message-ID: <202293.c1323029659@nixpkgs.nixlore.dev>
In-Reply-To: <202293@nixpkgs.nixlore.dev>
References: <202293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/202293#issuecomment-1323029659
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would you like to try the following patch?
```diff
diff --git a/pkgs/development/libraries/qt-6/modules/qttools.nix b/pkgs/development/libraries/qt-6/modules/qttools.nix
index b1cf5dd2c14..ec585df3ea4 100644
--- a/pkgs/development/libraries/qt-6/modules/qttools.nix
+++ b/pkgs/development/libraries/qt-6/modules/qttools.nix
@@ -8,4 +8,8 @@
 qtModule {
   pname = "qttools";
   qtInputs = [ qtbase qtdeclarative ];
+  postPatch = ''
+    substituteInPlace src/linguist/shared/runqttool.cpp \
+      --replace "QLibraryInfo::LibraryExecutablesPath" "$dev/libexec"
+  '';
 }
```
