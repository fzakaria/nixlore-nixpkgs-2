From: "marius david" <marius@mariusdavid.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 23/24] funkin: patch write folder
Date: Thu, 10 Mar 2022 17:34:29 +0000
Message-ID: <163583.patch.be71d70aa76d@nixpkgs.nixlore.dev>
In-Reply-To: <163583@nixpkgs.nixlore.dev>
References: <163583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163583/commits/be71d70aa76dcb86c99e4a6eb7db69183149cb16
X-GitHub-Login: marius851000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fu/funkin/package.nix            | 12 ++---
 .../fu/funkin/write-in-app-storage.diff       | 52 +++++++++++++++++++
 2 files changed, 58 insertions(+), 6 deletions(-)
 create mode 100644 pkgs/by-name/fu/funkin/write-in-app-storage.diff

diff --git a/pkgs/by-name/fu/funkin/package.nix b/pkgs/by-name/fu/funkin/package.nix
index cfef080efede..26f64eaeb071 100644
--- a/pkgs/by-name/fu/funkin/package.nix
+++ b/pkgs/by-name/fu/funkin/package.nix
@@ -46,7 +46,13 @@ stdenv.mkDerivation rec {
     })
   ];
 
+  patches = [ ./write-in-app-storage.diff ];
+
   postPatch = ''
+    substituteInPlace source/funkin/util/Constants.hx \
+      --replace "funkin.util.macro.GitCommit.getGitCommitHash();" "\"unspecified-nix\";" \
+      --replace "funkin.util.macro.GitCommit.getGitBranch()" "\"main\""
+
     # Real API keys are stripped from repo
     cat >source/APIStuff.hx <<EOF
     package;
@@ -113,12 +119,6 @@ stdenv.mkDerivation rec {
 
   enableParallelBuilding = true;
 
-  prePatch = ''
-    substituteInPlace source/funkin/util/Constants.hx \
-      --replace "funkin.util.macro.GitCommit.getGitCommitHash();" "\"unspecified-nix\";" \
-      --replace "funkin.util.macro.GitCommit.getGitBranch()" "\"main\""
-  '';
-
   buildPhase = ''
     runHook preBuild
 
diff --git a/pkgs/by-name/fu/funkin/write-in-app-storage.diff b/pkgs/by-name/fu/funkin/write-in-app-storage.diff
new file mode 100644
index 000000000000..7bcc14e89b69
--- /dev/null
+++ b/pkgs/by-name/fu/funkin/write-in-app-storage.diff
@@ -0,0 +1,52 @@
+diff --git a/source/funkin/modding/PolymodHandler.hx b/source/funkin/modding/PolymodHandler.hx
+index ae754b78..c70d6455 100644
+--- a/source/funkin/modding/PolymodHandler.hx
++++ b/source/funkin/modding/PolymodHandler.hx
+@@ -41,7 +41,7 @@ class PolymodHandler
+     #elseif REDIRECT_ASSETS_FOLDER
+     '../../../../example_mods'
+     #else
+-    'mods'
++    lime.system.System.applicationStorageDirectory + 'mods'
+     #end;
+ 
+   static final CORE_FOLDER:Null<String> =
+diff --git a/source/funkin/play/PlayState.hx b/source/funkin/play/PlayState.hx
+index f55cef38..b2a7940d 100644
+--- a/source/funkin/play/PlayState.hx
++++ b/source/funkin/play/PlayState.hx
+@@ -2820,7 +2820,7 @@ class PlayState extends MusicBeatSubState
+     // spitter for ravy, teehee!!
+     var writer = new json2object.JsonWriter<Array<ScoreInput>>();
+     var output = writer.write(inputSpitter, '  ');
+-    sys.io.File.saveContent("./scores.json", output);
++    sys.io.File.saveContent(lime.system.System.applicationStorageDirectory + "scores.json", output);
+     #end
+ 
+     deathCounter = 0;
+diff --git a/source/funkin/util/logging/CrashHandler.hx b/source/funkin/util/logging/CrashHandler.hx
+index 71d1ad39..ed06ceff 100644
+--- a/source/funkin/util/logging/CrashHandler.hx
++++ b/source/funkin/util/logging/CrashHandler.hx
+@@ -11,7 +11,7 @@ import flixel.FlxG.FlxRenderMethod;
+ @:nullSafety
+ class CrashHandler
+ {
+-  public static final LOG_FOLDER = 'logs';
++  public static final LOG_FOLDER = lime.system.System.applicationStorageDirectory + 'logs';
+ 
+   /**
+    * Called before exiting the game when a standard error occurs, like a thrown exception.
+diff --git a/source/funkin/util/plugins/ScreenshotPlugin.hx b/source/funkin/util/plugins/ScreenshotPlugin.hx
+index c859710d..ed23579a 100644
+--- a/source/funkin/util/plugins/ScreenshotPlugin.hx
++++ b/source/funkin/util/plugins/ScreenshotPlugin.hx
+@@ -38,7 +38,7 @@ typedef ScreenshotPluginParams =
+  */
+ class ScreenshotPlugin extends FlxBasic
+ {
+-  public static final SCREENSHOT_FOLDER = 'screenshots';
++  public static final SCREENSHOT_FOLDER = lime.system.System.applicationStorageDirectory + 'screenshots';
+ 
+   var _hotkeys:Array<FlxKey>;
+ 
