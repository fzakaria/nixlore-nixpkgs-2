From: "Andrew Bueide" <andrew@abueide.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Getting closer
Date: Mon, 21 Jun 2021 03:25:02 +0000
Message-ID: <127622.patch.0a9a5f53ae2f@nixpkgs.nixlore.dev>
In-Reply-To: <127622@nixpkgs.nixlore.dev>
References: <127622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127622/commits/0a9a5f53ae2f6d51fbea060ce95611c6f7090c63
X-GitHub-Login: abueide
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .idea/.gitignore                              |  8 ++
 .idea/inspectionProfiles/Project_Default.xml  |  7 ++
 .idea/misc.xml                                |  6 ++
 .idea/modules.xml                             |  8 ++
 .idea/vcs.xml                                 |  6 ++
 nixpkgs.iml                                   | 11 +++
 .../tools/godot-kotlin/default.nix            | 95 +++++++++++++++++++
 .../dont_clobber_environment.patch            | 19 ++++
 .../tools/godot-kotlin/export-templates.nix   | 17 ++++
 .../tools/godot-kotlin/headless.nix           | 18 ++++
 .../godot-kotlin/pkg_config_additions.patch   | 32 +++++++
 .../development/tools/godot-kotlin/server.nix | 18 ++++
 pkgs/top-level/all-packages.nix               |  2 +
 13 files changed, 247 insertions(+)
 create mode 100644 .idea/.gitignore
 create mode 100644 .idea/inspectionProfiles/Project_Default.xml
 create mode 100644 .idea/misc.xml
 create mode 100644 .idea/modules.xml
 create mode 100644 .idea/vcs.xml
 create mode 100644 nixpkgs.iml
 create mode 100644 pkgs/development/tools/godot-kotlin/default.nix
 create mode 100644 pkgs/development/tools/godot-kotlin/dont_clobber_environment.patch
 create mode 100644 pkgs/development/tools/godot-kotlin/export-templates.nix
 create mode 100644 pkgs/development/tools/godot-kotlin/headless.nix
 create mode 100644 pkgs/development/tools/godot-kotlin/pkg_config_additions.patch
 create mode 100644 pkgs/development/tools/godot-kotlin/server.nix

diff --git a/.idea/.gitignore b/.idea/.gitignore
new file mode 100644
index 000000000000..73f69e095861
--- /dev/null
+++ b/.idea/.gitignore
@@ -0,0 +1,8 @@
+# Default ignored files
+/shelf/
+/workspace.xml
+# Datasource local storage ignored files
+/dataSources/
+/dataSources.local.xml
+# Editor-based HTTP Client requests
+/httpRequests/
diff --git a/.idea/inspectionProfiles/Project_Default.xml b/.idea/inspectionProfiles/Project_Default.xml
new file mode 100644
index 000000000000..9c69411050ea
--- /dev/null
+++ b/.idea/inspectionProfiles/Project_Default.xml
@@ -0,0 +1,7 @@
+<component name="InspectionProjectProfileManager">
+  <profile version="1.0">
+    <option name="myName" value="Project Default" />
+    <inspection_tool class="Eslint" enabled="true" level="WARNING" enabled_by_default="true" />
+    <inspection_tool class="TsLint" enabled="true" level="WARNING" enabled_by_default="true" />
+  </profile>
+</component>
\ No newline at end of file
diff --git a/.idea/misc.xml b/.idea/misc.xml
new file mode 100644
index 000000000000..644a94433952
--- /dev/null
+++ b/.idea/misc.xml
@@ -0,0 +1,6 @@
+<?xml version="1.0" encoding="UTF-8"?>
+<project version="4">
+  <component name="ProjectRootManager" version="2" languageLevel="JDK_16" project-jdk-name="openjdk-16" project-jdk-type="JavaSDK">
+    <output url="file://$PROJECT_DIR$/out" />
+  </component>
+</project>
\ No newline at end of file
diff --git a/.idea/modules.xml b/.idea/modules.xml
new file mode 100644
index 000000000000..27bb2c5ff6d0
--- /dev/null
+++ b/.idea/modules.xml
@@ -0,0 +1,8 @@
+<?xml version="1.0" encoding="UTF-8"?>
+<project version="4">
+  <component name="ProjectModuleManager">
+    <modules>
+      <module fileurl="file://$PROJECT_DIR$/nixpkgs.iml" filepath="$PROJECT_DIR$/nixpkgs.iml" />
+    </modules>
+  </component>
+</project>
\ No newline at end of file
diff --git a/.idea/vcs.xml b/.idea/vcs.xml
new file mode 100644
index 000000000000..35eb1ddfbbc0
--- /dev/null
+++ b/.idea/vcs.xml
@@ -0,0 +1,6 @@
+<?xml version="1.0" encoding="UTF-8"?>
+<project version="4">
+  <component name="VcsDirectoryMappings">
+    <mapping directory="" vcs="Git" />
+  </component>
+</project>
\ No newline at end of file
diff --git a/nixpkgs.iml b/nixpkgs.iml
new file mode 100644
index 000000000000..13d36d4bc694
--- /dev/null
+++ b/nixpkgs.iml
@@ -0,0 +1,11 @@
+<?xml version="1.0" encoding="UTF-8"?>
+<module type="JAVA_MODULE" version="4">
+  <component name="NewModuleRootManager" inherit-compiler-output="true">
+    <exclude-output />
+    <content url="file://$MODULE_DIR$">
+      <sourceFolder url="file://$MODULE_DIR$/nixos/modules/services/amqp/activemq" isTestSource="false" />
+    </content>
+    <orderEntry type="inheritedJdk" />
+    <orderEntry type="sourceFolder" forTests="false" />
+  </component>
+</module>
\ No newline at end of file
diff --git a/pkgs/development/tools/godot-kotlin/default.nix b/pkgs/development/tools/godot-kotlin/default.nix
new file mode 100644
index 000000000000..aaa522c3bd17
--- /dev/null
+++ b/pkgs/development/tools/godot-kotlin/default.nix
@@ -0,0 +1,95 @@
+{ stdenv, lib, fetchFromGitHub, scons, pkg-config, udev, libX11, jdk
+, libXcursor , libXinerama, libXrandr, libXrender, libpulseaudio
+, libXi, libXext, libXfixes, freetype, openssl
+, alsa-lib, libGLU, zlib, yasm
+, withUdev ? true
+}:
+
+let
+  options = {
+    touch = libXi != null;
+    pulseaudio = false;
+    udev = withUdev;
+  };
+  godot_kotlin_version = "0.2.0-3.3.2";
+  godot-kotlin = fetchFromGitHub {
+    owner  = "utopia-rise";
+    repo   = "godot-kotlin-jvm";
+    rev    = "${godot_kotlin_version}";
+    sha256 = "1g295gdam6hn4hf94hlvlk337b2hhch2az8yc424y6abq6h5xb1v";
+  };
+
+in stdenv.mkDerivation rec {
+  pname = "godot-kotlin";
+  version = "3.3.2";
+
+  src = fetchFromGitHub {
+    owner  = "godotengine";
+    repo   = "godot";
+    rev    = "${version}-stable";
+    sha256 = "0rfm6sbbwzvsn76a8aqagd7cqdzmk8qxphgl89k7y982l9a5sz50";
+  };
+
+  nativeBuildInputs = [ pkg-config ];
+  buildInputs = [
+    scons udev libX11 libXcursor libXinerama libXrandr libXrender jdk
+    libXi libXext libXfixes freetype openssl alsa-lib libpulseaudio
+    libGLU zlib yasm
+  ];
+
+  patches = [
+    ./pkg_config_additions.patch
+    ./dont_clobber_environment.patch
+  ];
+
+  enableParallelBuilding = true;
+
+  sconsFlags = "target=release_debug platform=x11";
+  preConfigure = ''
+    sconsFlags+=" ${lib.concatStringsSep " " (lib.mapAttrsToList (k: v: "${k}=${builtins.toJSON v}") options)}"
+  '';
+
+  postUnpack = ''
+    mkdir $sourceRoot/modules/kotlin_jvm/
+    cp -r ${godot-kotlin}/. $sourceRoot/modules/kotlin_jvm
+  '';
+
+  postBuild = ''
+    echo $JAVA_HOME
+    cd modules/kotlin_jvm/harness/tests/
+    jlink --add-modules java.base,java.logging,jdk.jdwp.agent,jdk.management.agent --output jre
+    ./gradlew build
+  '';
+
+  outputs = [ "out" "dev" "man" ];
+
+  installPhase = ''
+    mkdir -p "$out/bin"
+    cp bin/godot.* $out/bin/godot
+
+    mkdir "$dev"
+    cp -r modules/gdnative/include $dev
+
+    mkdir -p "$man/share/man/man6"
+    cp misc/dist/linux/godot.6 "$man/share/man/man6/"
+
+    mkdir -p "$out"/share/{applications,icons/hicolor/scalable/apps}
+    cp misc/dist/linux/org.godotengine.Godot.desktop "$out/share/applications/"
+    cp icon.svg "$out/share/icons/hicolor/scalable/apps/godot.svg"
+    cp icon.png "$out/share/icons/godot.png"
+    substituteInPlace "$out/share/applications/org.godotengine.Godot.desktop" \
+      --replace "Exec=godot" "Exec=$out/bin/godot"
+  '';
+
+  shellHook = ''
+    export JAVA_HOME=${jdk.home}
+  '';
+
+  meta = with lib; {
+    homepage    = "https://godotengine.org";
+    description = "Free and Open Source 2D and 3D game engine";
+    license     = licenses.mit;
+    platforms   = [ "i686-linux" "x86_64-linux" ];
+    maintainers = with maintainers; [ twey ];
+  };
+}
diff --git a/pkgs/development/tools/godot-kotlin/dont_clobber_environment.patch b/pkgs/development/tools/godot-kotlin/dont_clobber_environment.patch
new file mode 100644
index 000000000000..74e1241513ba
--- /dev/null
+++ b/pkgs/development/tools/godot-kotlin/dont_clobber_environment.patch
@@ -0,0 +1,19 @@
+diff --git a/SConstruct b/SConstruct
+index d138c7b250..c925bf908e 100644
+--- a/SConstruct
++++ b/SConstruct
+@@ -65,10 +65,10 @@ elif platform_arg == "javascript":
+ # want to have to pull in manually.
+ # Then we prepend PATH to make it take precedence, while preserving SCons' own entries.
+ env_base = Environment(tools=custom_tools)
+-env_base.PrependENVPath("PATH", os.getenv("PATH"))
+-env_base.PrependENVPath("PKG_CONFIG_PATH", os.getenv("PKG_CONFIG_PATH"))
+-if "TERM" in os.environ:  # Used for colored output.
+-    env_base["ENV"]["TERM"] = os.environ["TERM"]
++for k in ("TERM", "PATH", "PKG_CONFIG_PATH"):
++    if (k in os.environ):
++        env_base["ENV"][k] = os.environ[k]
++
+
+ env_base.disabled_modules = []
+ env_base.use_ptrcall = False
diff --git a/pkgs/development/tools/godot-kotlin/export-templates.nix b/pkgs/development/tools/godot-kotlin/export-templates.nix
new file mode 100644
index 000000000000..bfcf3e3b3dca
--- /dev/null
+++ b/pkgs/development/tools/godot-kotlin/export-templates.nix
@@ -0,0 +1,17 @@
+{ godot, lib }:
+
+# https://docs.godotengine.org/en/stable/development/compiling/compiling_for_x11.html#building-export-templates
+godot.overrideAttrs (oldAttrs: rec {
+  pname = "godot-export-templates";
+  sconsFlags = "target=release platform=x11 tools=no";
+  installPhase = ''
+    # The godot export command expects the export templates at
+    # .../share/godot/templates/3.2.3.stable with 3.2.3 being the godot version.
+    mkdir -p "$out/share/godot/templates/${oldAttrs.version}.stable"
+    cp bin/godot.x11.opt.64 $out/share/godot/templates/${oldAttrs.version}.stable/linux_x11_64_release
+  '';
+  outputs = [ "out" ];
+  meta.description =
+    "Free and Open Source 2D and 3D game engine (export templates)";
+  meta.maintainers = with lib.maintainers; [ twey jojosch ];
+})
diff --git a/pkgs/development/tools/godot-kotlin/headless.nix b/pkgs/development/tools/godot-kotlin/headless.nix
new file mode 100644
index 000000000000..a8d640eba1aa
--- /dev/null
+++ b/pkgs/development/tools/godot-kotlin/headless.nix
@@ -0,0 +1,18 @@
+{ godot, lib }:
+godot.overrideAttrs (oldAttrs: rec {
+  pname = "godot-headless";
+  sconsFlags = "target=release_debug platform=server tools=yes";
+  installPhase = ''
+    mkdir -p "$out/bin"
+    cp bin/godot_server.* $out/bin/godot-headless
+
+    mkdir "$dev"
+    cp -r modules/gdnative/include $dev
+
+    mkdir -p "$man/share/man/man6"
+    cp misc/dist/linux/godot.6 "$man/share/man/man6/"
+  '';
+  meta.description =
+    "Free and Open Source 2D and 3D game engine (headless build)";
+  meta.maintainers = with lib.maintainers; [ twey yusdacra ];
+})
diff --git a/pkgs/development/tools/godot-kotlin/pkg_config_additions.patch b/pkgs/development/tools/godot-kotlin/pkg_config_additions.patch
new file mode 100644
index 000000000000..f5ab667f1808
--- /dev/null
+++ b/pkgs/development/tools/godot-kotlin/pkg_config_additions.patch
@@ -0,0 +1,32 @@
+diff --git a/platform/x11/detect.py b/platform/x11/detect.py
+index 91652aad55..d12389f9f2 100644
+--- a/platform/x11/detect.py
++++ b/platform/x11/detect.py
+@@ -218,6 +218,11 @@ def configure(env):
+     env.ParseConfig("pkg-config xrender --cflags --libs")
+     env.ParseConfig("pkg-config xi --cflags --libs")
+
++    env.ParseConfig("pkg-config xext --cflags --libs")
++    env.ParseConfig("pkg-config xfixes --cflags --libs")
++    env.ParseConfig("pkg-config glu --cflags --libs")
++    env.ParseConfig("pkg-config zlib --cflags --libs")
++
+     if env["touch"]:
+         env.Append(CPPDEFINES=["TOUCH_ENABLED"])
+
+@@ -323,6 +328,7 @@ def configure(env):
+         print("Enabling ALSA")
+         env["alsa"] = True
+         env.Append(CPPDEFINES=["ALSA_ENABLED", "ALSAMIDI_ENABLED"])
++        env.ParseConfig("pkg-config alsa --cflags --libs")
+     else:
+         print("ALSA libraries not found, disabling driver")
+
+@@ -340,6 +346,7 @@ def configure(env):
+             if os.system("pkg-config --exists libudev") == 0:  # 0 means found
+                 print("Enabling udev support")
+                 env.Append(CPPDEFINES=["UDEV_ENABLED"])
++                env.ParseConfig("pkg-config libudev --cflags --libs")
+             else:
+                 print("libudev development libraries not found, disabling udev support")
+     else:
diff --git a/pkgs/development/tools/godot-kotlin/server.nix b/pkgs/development/tools/godot-kotlin/server.nix
new file mode 100644
index 000000000000..4254dc746b66
--- /dev/null
+++ b/pkgs/development/tools/godot-kotlin/server.nix
@@ -0,0 +1,18 @@
+{ godot, lib }:
+godot.overrideAttrs (oldAttrs: rec {
+  pname = "godot-server";
+  sconsFlags = "target=release platform=server tools=no";
+  installPhase = ''
+    mkdir -p "$out/bin"
+    cp bin/godot_server.* $out/bin/godot-server
+
+    mkdir "$dev"
+    cp -r modules/gdnative/include $dev
+
+    mkdir -p "$man/share/man/man6"
+    cp misc/dist/linux/godot.6 "$man/share/man/man6/"
+  '';
+  meta.description =
+    "Free and Open Source 2D and 3D game engine (server build)";
+  meta.maintainers = with lib.maintainers; [ twey yusdacra ];
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ac556661c1ad..04be55c1126d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5317,6 +5317,8 @@ in
 
   godot = callPackage ../development/tools/godot {};
 
+  godot-kotlin = callPackage ../development/tools/godot-kotlin {};
+
   godot-export-templates = callPackage ../development/tools/godot/export-templates.nix { };
 
   godot-headless = callPackage ../development/tools/godot/headless.nix { };
