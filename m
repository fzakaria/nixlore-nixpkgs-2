From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/9] qt6.qtspeech: init at 6.4.0
Date: Thu, 29 Sep 2022 12:12:09 +0000
Message-ID: <193511.patch.2b96f0ca6d3a@nixpkgs.nixlore.dev>
In-Reply-To: <193511@nixpkgs.nixlore.dev>
References: <193511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193511/commits/2b96f0ca6d3a0859e76f07337685973794b27716
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/qt-6/default.nix       |  1 +
 .../libraries/qt-6/modules/qtspeech.nix           | 15 +++++++++++++++
 2 files changed, 16 insertions(+)
 create mode 100644 pkgs/development/libraries/qt-6/modules/qtspeech.nix

diff --git a/pkgs/development/libraries/qt-6/default.nix b/pkgs/development/libraries/qt-6/default.nix
index 5be5cee6027a..22012a42f3cd 100644
--- a/pkgs/development/libraries/qt-6/default.nix
+++ b/pkgs/development/libraries/qt-6/default.nix
@@ -71,6 +71,7 @@ let
       qtserialbus = callPackage ./modules/qtserialbus.nix { };
       qtserialport = callPackage ./modules/qtserialport.nix { };
       qtshadertools = callPackage ./modules/qtshadertools.nix { };
+      qtspeech = callPackage ./modules/qtspeech.nix { };
       qtquick3d = callPackage ./modules/qtquick3d.nix { };
       qtquicktimeline = callPackage ./modules/qtquicktimeline.nix { };
       qtremoteobjects = callPackage ./modules/qtremoteobjects.nix { };
diff --git a/pkgs/development/libraries/qt-6/modules/qtspeech.nix b/pkgs/development/libraries/qt-6/modules/qtspeech.nix
new file mode 100644
index 000000000000..64f1e2c14a8e
--- /dev/null
+++ b/pkgs/development/libraries/qt-6/modules/qtspeech.nix
@@ -0,0 +1,15 @@
+{ qtModule
+, qtbase
+, qtmultimedia
+, pkg-config
+, flite
+, alsa-lib
+, speechd
+}:
+
+qtModule {
+  pname = "qtspeech";
+  qtInputs = [ qtbase qtmultimedia ];
+  nativeBuildInputs = [ pkg-config ];
+  buildInputs = [ flite alsa-lib speechd ];
+}
