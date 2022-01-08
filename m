From: =?utf-8?q?Mustafa_=C3=87al=C4=B1=C5=9Fkan?= <muscaln@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] multimc: unstable-2021-09-08 -> 0.6.14
Date: Sat, 08 Jan 2022 08:53:53 +0000
Message-ID: <153967.patch.1aeda8bfc4b2@nixpkgs.nixlore.dev>
In-Reply-To: <153967@nixpkgs.nixlore.dev>
References: <153967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153967/commits/1aeda8bfc4b20dc4205830cc33b69387b468f721
X-GitHub-Login: muscaln
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../multimc/0001-pick-latest-java-first.patch | 48 --------------
 pkgs/games/multimc/default.nix                | 66 ++++++++++++++-----
 pkgs/games/multimc/hardcode-jdk-paths.patch   | 63 ++++++++++++++++++
 3 files changed, 114 insertions(+), 63 deletions(-)
 delete mode 100644 pkgs/games/multimc/0001-pick-latest-java-first.patch
 create mode 100644 pkgs/games/multimc/hardcode-jdk-paths.patch

diff --git a/pkgs/games/multimc/0001-pick-latest-java-first.patch b/pkgs/games/multimc/0001-pick-latest-java-first.patch
deleted file mode 100644
index a65dcbfd037d..000000000000
--- a/pkgs/games/multimc/0001-pick-latest-java-first.patch
+++ /dev/null
@@ -1,48 +0,0 @@
-From 44e1b2a19a869b907b40e56c85c8a47aa6c22097 Mon Sep 17 00:00:00 2001
-From: =?UTF-8?q?Mustafa=20=C3=87al=C4=B1=C5=9Fkan?= <musfay@protonmail.com>
-Date: Tue, 22 Jun 2021 21:50:11 +0300
-Subject: [PATCH] pick latest java first
-
----
- launcher/java/JavaInstallList.cpp | 4 ++--
- launcher/java/JavaUtils.cpp       | 2 +-
- 2 files changed, 3 insertions(+), 3 deletions(-)
-
-diff --git a/launcher/java/JavaInstallList.cpp b/launcher/java/JavaInstallList.cpp
-index 0bded03c..40898e20 100644
---- a/launcher/java/JavaInstallList.cpp
-+++ b/launcher/java/JavaInstallList.cpp
-@@ -120,8 +120,8 @@ void JavaInstallList::updateListData(QList<BaseVersionPtr> versions)
- 
- bool sortJavas(BaseVersionPtr left, BaseVersionPtr right)
- {
--    auto rleft = std::dynamic_pointer_cast<JavaInstall>(left);
--    auto rright = std::dynamic_pointer_cast<JavaInstall>(right);
-+    auto rleft = std::dynamic_pointer_cast<JavaInstall>(right);
-+    auto rright = std::dynamic_pointer_cast<JavaInstall>(left);
-     return (*rleft) > (*rright);
- }
- 
-diff --git a/launcher/java/JavaUtils.cpp b/launcher/java/JavaUtils.cpp
-index 5f004a10..6d633631 100644
---- a/launcher/java/JavaUtils.cpp
-+++ b/launcher/java/JavaUtils.cpp
-@@ -350,7 +350,6 @@ QList<QString> JavaUtils::FindJavaPaths()
-     qDebug() << "Linux Java detection incomplete - defaulting to \"java\"";
- 
-     QList<QString> javas;
--    javas.append(this->GetDefaultJava()->path);
-     auto scanJavaDir = [&](const QString & dirPath)
-     {
-         QDir dir(dirPath);
-@@ -379,6 +378,7 @@ QList<QString> JavaUtils::FindJavaPaths()
-     // general locations used by distro packaging
-     scanJavaDir("/usr/lib/jvm");
-     scanJavaDir("/usr/lib32/jvm");
-+    javas.append(this->GetDefaultJava()->path);
-     // javas stored in MultiMC's folder
-     scanJavaDir("java");
-     return javas;
--- 
-2.31.1
-
diff --git a/pkgs/games/multimc/default.nix b/pkgs/games/multimc/default.nix
index ac6aa44254bf..26f04f71cde4 100644
--- a/pkgs/games/multimc/default.nix
+++ b/pkgs/games/multimc/default.nix
@@ -1,6 +1,9 @@
 { lib
 , mkDerivation
 , fetchFromGitHub
+, makeDesktopItem
+, substituteAll
+, fetchpatch
 , cmake
 , jdk8
 , jdk
@@ -25,40 +28,73 @@ let
     libGL
   ];
 in
-  
+
 mkDerivation rec {
   pname = "multimc";
-  version = "unstable-2021-09-08";
-  
+  version = "0.6.14";
+
   src = fetchFromGitHub {
     owner = "MultiMC";
     repo = "MultiMC5";
-    rev = "e2355eb276bf355ca4acf526a0f3cc390aa88f8b";
-    sha256 = "3G9QPoAbC+uVfUYR0Kq6hnxl9c2mvCzIEYGjwfarQJ8=";
+    rev = version;
+    sha256 = "7tM+z35dtUIN/UioJ7zTP8kdRKlTJIrWRkA08B8ci3A=";
     fetchSubmodules = true;
   };
-  
+
   nativeBuildInputs = [ cmake file makeWrapper ];
   buildInputs = [ qtbase jdk8 zlib ];
 
-  patches = [ ./0001-pick-latest-java-first.patch ];
+  patches = [
+    (fetchpatch {
+      name = "revert-lin-system-installation.patch";
+      url = "https://aur.archlinux.org/cgit/aur.git/plain/0001-Readd-lin-system-and-LAUNCHER_LINUX_DATADIR.patch?h=multimc5&id=baf9bef2b7782abb234be9f879df4fe8fc3cb22a";
+      sha256 = "sha256-JOQ2jIAcSJfzMRqR4jGwK1vyJwTf/V7O/bdh3UMfwUg=";
+    })
+    (fetchpatch {
+      name = "mmc-brand.patch";
+      url = "https://aur.archlinux.org/cgit/aur.git/plain/mmc-brand.patch?h=multimc5&id=baf9bef2b7782abb234be9f879df4fe8fc3cb22a";
+      sha256 = "sha256-1bBEfD9TrQrwuzIDBsj6OW0/kKiKOK4y0IJoFzNk1SY=";
+    })
+    (fetchpatch {
+      name = "fix-jar-locations.patch";
+      url = "https://aur.archlinux.org/cgit/aur.git/plain/fix-jars.patch?h=multimc5&id=baf9bef2b7782abb234be9f879df4fe8fc3cb22a";
+      sha256 = "sha256-QlhlJ5TbXtrmElzHsAnHdzmplWr3G9LJm9UT8HTWmAI=";
+    })
+    (substituteAll {
+      src = ./hardcode-jdk-paths.patch;
+      jdk = jdk;
+      jdk8 = jdk8;
+    })
+  ];
 
   postPatch = ''
-    # hardcode jdk paths
-    substituteInPlace launcher/java/JavaUtils.cpp \
-      --replace 'scanJavaDir("/usr/lib/jvm")' 'javas.append("${jdk}/lib/openjdk/bin/java")' \
-      --replace 'scanJavaDir("/usr/lib32/jvm")' 'javas.append("${jdk8}/lib/openjdk/bin/java")'
-
     # add client ID
     substituteInPlace notsecrets/Secrets.cpp \
       --replace 'QString MSAClientID = "";' 'QString MSAClientID = "${msaClientID}";'
   '';
 
-  cmakeFlags = [ "-DMultiMC_LAYOUT=lin-system" ];
+  cmakeFlags = [
+    "-DLauncher_LAYOUT=lin-system"
+    "-DLauncher_APP_BINARY_NAME=${pname}"
+    "-DLauncher_SHARE_DEST_DIR=share/${pname}"
+  ];
+
+  desktopItem = makeDesktopItem {
+    name = "multimc";
+    exec = "multimc";
+    icon = "multimc";
+    desktopName = "MultiMC";
+    genericName = "Minecraft Launcher";
+    comment = meta.description;
+    categories = "Game;";
+    extraEntries = ''
+      Keywords=game;Minecraft;
+    '';
+  };
 
   postInstall = ''
-    install -Dm644 ../launcher/resources/multimc/scalable/multimc.svg $out/share/pixmaps/multimc.svg
-    install -Dm755 ../launcher/package/linux/multimc.desktop $out/share/applications/multimc.desktop
+    install -Dm644 ../launcher/package/ubuntu/multimc/opt/multimc/icon.svg $out/share/pixmaps/multimc.svg
+    install -Dm755 ${desktopItem}/share/applications/multimc.desktop -t $out/share/applications
 
     # xorg.xrandr needed for LWJGL [2.9.2, 3) https://github.com/LWJGL/lwjgl/issues/128
     wrapProgram $out/bin/multimc \
diff --git a/pkgs/games/multimc/hardcode-jdk-paths.patch b/pkgs/games/multimc/hardcode-jdk-paths.patch
new file mode 100644
index 000000000000..a746670eb757
--- /dev/null
+++ b/pkgs/games/multimc/hardcode-jdk-paths.patch
@@ -0,0 +1,63 @@
+diff --git a/launcher/java/JavaInstallList.cpp b/launcher/java/JavaInstallList.cpp
+index 07f2bd8c..a0a60871 100644
+--- a/launcher/java/JavaInstallList.cpp
++++ b/launcher/java/JavaInstallList.cpp
+@@ -120,8 +120,8 @@ void JavaInstallList::updateListData(QList<BaseVersionPtr> versions)
+ 
+ bool sortJavas(BaseVersionPtr left, BaseVersionPtr right)
+ {
+-    auto rleft = std::dynamic_pointer_cast<JavaInstall>(left);
+-    auto rright = std::dynamic_pointer_cast<JavaInstall>(right);
++    auto rleft = std::dynamic_pointer_cast<JavaInstall>(right);
++    auto rright = std::dynamic_pointer_cast<JavaInstall>(left);
+     return (*rleft) > (*rright);
+ }
+ 
+diff --git a/launcher/java/JavaUtils.cpp b/launcher/java/JavaUtils.cpp
+index fd7e43e9..f60de918 100644
+--- a/launcher/java/JavaUtils.cpp
++++ b/launcher/java/JavaUtils.cpp
+@@ -372,41 +372,9 @@ QList<QString> JavaUtils::FindJavaPaths()
+     qDebug() << "Linux Java detection incomplete - defaulting to \"java\"";
+ 
+     QList<QString> javas;
++    javas.append("@jdk@/lib/openjdk/bin/java");
++    javas.append("@jdk8@/lib/openjdk/bin/java");
+     javas.append(this->GetDefaultJava()->path);
+-    auto scanJavaDir = [&](const QString & dirPath)
+-    {
+-        QDir dir(dirPath);
+-        if(!dir.exists())
+-            return;
+-        auto entries = dir.entryInfoList(QDir::Dirs | QDir::NoDotAndDotDot | QDir::NoSymLinks);
+-        for(auto & entry: entries)
+-        {
+-
+-            QString prefix;
+-            if(entry.isAbsolute())
+-            {
+-                prefix = entry.absoluteFilePath();
+-            }
+-            else
+-            {
+-                prefix = entry.filePath();
+-            }
+-
+-            javas.append(FS::PathCombine(prefix, "jre/bin/java"));
+-            javas.append(FS::PathCombine(prefix, "bin/java"));
+-        }
+-    };
+-    // oracle RPMs
+-    scanJavaDir("/usr/java");
+-    // general locations used by distro packaging
+-    scanJavaDir("/usr/lib/jvm");
+-    scanJavaDir("/usr/lib64/jvm");
+-    scanJavaDir("/usr/lib32/jvm");
+-    // javas stored in MultiMC's folder
+-    scanJavaDir("java");
+-    // manually installed JDKs in /opt
+-    scanJavaDir("/opt/jdk");
+-    scanJavaDir("/opt/jdks");
+     return javas;
+ }
+ #else
