From: =?utf-8?q?G=C3=A9rald_Lelong?= <gerald.lelong@easymov.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qt5.qtserialbus: init at 5.12
Date: Mon, 08 Jun 2020 21:32:55 +0000
Message-ID: <89846.patch.be7a8df1fa46@nixpkgs.nixlore.dev>
In-Reply-To: <89846@nixpkgs.nixlore.dev>
References: <89846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89846/commits/be7a8df1fa46da4799e74df75b368c65ae78288e
X-GitHub-Login: lelongg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/qt-5/5.12/default.nix        | 1 +
 pkgs/development/libraries/qt-5/modules/qtserialbus.nix | 6 ++++++
 2 files changed, 7 insertions(+)
 create mode 100644 pkgs/development/libraries/qt-5/modules/qtserialbus.nix

diff --git a/pkgs/development/libraries/qt-5/5.12/default.nix b/pkgs/development/libraries/qt-5/5.12/default.nix
index afca6c7969b4..be57a0d3ac3e 100644
--- a/pkgs/development/libraries/qt-5/5.12/default.nix
+++ b/pkgs/development/libraries/qt-5/5.12/default.nix
@@ -153,6 +153,7 @@ let
       qtquickcontrols2 = callPackage ../modules/qtquickcontrols2.nix {};
       qtscript = callPackage ../modules/qtscript.nix {};
       qtsensors = callPackage ../modules/qtsensors.nix {};
+      qtserialbus = callPackage ../modules/qtserialbus.nix {};
       qtserialport = callPackage ../modules/qtserialport.nix {};
       qtspeech = callPackage ../modules/qtspeech.nix {};
       qtsvg = callPackage ../modules/qtsvg.nix {};
diff --git a/pkgs/development/libraries/qt-5/modules/qtserialbus.nix b/pkgs/development/libraries/qt-5/modules/qtserialbus.nix
new file mode 100644
index 000000000000..48968a254c65
--- /dev/null
+++ b/pkgs/development/libraries/qt-5/modules/qtserialbus.nix
@@ -0,0 +1,6 @@
+{ qtModule, qtbase, qtserialport }:
+
+qtModule {
+  name = "qtserialbus";
+  qtInputs = [ qtbase qtserialport ];
+}
