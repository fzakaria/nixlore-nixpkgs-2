From: "jo!" <me@j0.lol>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] wip sulu alfa
Date: Sat, 08 Jul 2023 11:57:14 +0000
Message-ID: <242259.patch.28d5a21816f2@nixpkgs.nixlore.dev>
In-Reply-To: <242259@nixpkgs.nixlore.dev>
References: <242259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242259/commits/28d5a21816f2d6e88bc361c8fb12a8218ad1cc21
X-GitHub-Login: j0lol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/shipwright/default.nix             |  16 +--
 pkgs/games/shipwright/lus-install-paths.patch | 108 +++++++++---------
 .../shipwright/soh-misc-otr-patches.patch     |  47 +++++---
 3 files changed, 87 insertions(+), 84 deletions(-)

diff --git a/pkgs/games/shipwright/default.nix b/pkgs/games/shipwright/default.nix
index 7f5702ad82bc..8bf4ada74fbd 100644
--- a/pkgs/games/shipwright/default.nix
+++ b/pkgs/games/shipwright/default.nix
@@ -37,8 +37,8 @@
 
         The supported variants are:
          - debug: Ocarina of Time Debug PAL GC (not Master Quest)
-         - pal-gc: Ocarina of Time PAL GameCube (may lead to crashes and instability)
-         - pal-n64-11: Ocarina of Time PAL GameCube
+         - pal-gc: Ocarina of Time PAL GameCube
+         - pal-11: Ocarina of Time PAL N64 1.1
 
         This is optional if you have imported an Ocarina of Time Master Quest ROM.
         If so, please set oot.enable to false and ootMq.enable to true.
@@ -49,8 +49,8 @@
       sha1 = {
         debug = "cee6bc3c2a634b41728f2af8da54d9bf8cc14099";
         pal-gc = "0227d7c0074f2d0ac935631990da8ec5914597b4";
-        pal-n64-11 = "cfbb98d392e4a9d39da8285d10cbef3974c2f012";
-      }.${variant} or (throw "Unsupported romVariant ${variant}. Valid options are 'debug' and 'pal-gc'.");
+        pal-11 = "cfbb98d392e4a9d39da8285d10cbef3974c2f012";
+      }.${variant} or (throw "Unsupported romVariant ${variant}. Valid options are 'debug', 'pal-11' and 'pal-gc'.");
     };
   }
 
@@ -97,13 +97,13 @@ assert (lib.assertMsg (oot.enable || ootMq.enable) "At least one of 'oot.enable'
 
 stdenv.mkDerivation rec {
   pname = "shipwright";
-  version = "7.0.2";
+  version = "7.1.0";
 
   src = fetchFromGitHub {
     owner = "harbourmasters";
     repo = "shipwright";
     rev = version;
-    hash = "sha256-2VCcczGWSvp6hk8FTA1/T1E1KkrrvWyOdkEw8eiYYnY=";
+    hash = "sha256-Q1Z2uSZpRk6a/ZeJkoxhFhUcDch5f+D14cIleLZ0Hes=";
     fetchSubmodules = true;
   };
 
@@ -141,8 +141,8 @@ stdenv.mkDerivation rec {
 
   patches = [
     # These patches make soh look inside the nix store for data files (the controller database and the OTRs)
-    ./lus-install-paths.patch
-    ./soh-misc-otr-patches.patch
+    # ./lus-install-paths.patch
+    # ./soh-misc-otr-patches.patch
   ];
 
   cmakeFlags = [
diff --git a/pkgs/games/shipwright/lus-install-paths.patch b/pkgs/games/shipwright/lus-install-paths.patch
index c14ecccfed0f..d308d32a5365 100644
--- a/pkgs/games/shipwright/lus-install-paths.patch
+++ b/pkgs/games/shipwright/lus-install-paths.patch
@@ -1,33 +1,32 @@
-Submodule libultraship contains modified content
-diff --git a/libultraship/src/CMakeLists.txt b/libultraship/src/CMakeLists.txt
-index f95c3c9..5b967b9 100644
---- a/libultraship/src/CMakeLists.txt
-+++ b/libultraship/src/CMakeLists.txt
-@@ -74,7 +74,10 @@ target_sources(libultraship PRIVATE ${Source_Files__Controller})
+diff --git a/src/CMakeLists.txt b/src/CMakeLists.txt
+index 64e000e..cee7da9 100644
+--- a/src/CMakeLists.txt
++++ b/src/CMakeLists.txt
+@@ -9,7 +9,10 @@ endif()
  
- #=================== Core ===================
+ #=================== Top-Level ===================
  
-+configure_file( ${CMAKE_CURRENT_SOURCE_DIR}/install_config.h.in ${CMAKE_BINARY_DIR}/install_config.h @ONLY)
++configure_file( ${CMAKE_CURRENT_SOURCE_DIR}/install_config.h.in ${CMAKE_CURRENT_BINARY_DIR}/install_config.h @ONLY)
 +
- set(Source_Files__Core
-+    ${CMAKE_BINARY_DIR}/install_config.h
-     ${CMAKE_CURRENT_SOURCE_DIR}/core/Window.h
-     ${CMAKE_CURRENT_SOURCE_DIR}/core/Window.cpp
-     ${CMAKE_CURRENT_SOURCE_DIR}/core/ConsoleVariable.h
-@@ -329,7 +332,7 @@ endif()
+ set(Source_Files__TopLevel
++    ${CMAKE_CURRENT_BINARY_DIR}/install_config.h
+     ${CMAKE_CURRENT_SOURCE_DIR}/Context.h
+     ${CMAKE_CURRENT_SOURCE_DIR}/Context.cpp
+ )
+@@ -351,7 +354,7 @@ endif()
  #=================== Packages & Includes ===================
  
  target_include_directories(libultraship
 -    PRIVATE ${CMAKE_CURRENT_SOURCE_DIR}/../extern
-+    PRIVATE ${CMAKE_CURRENT_SOURCE_DIR}/../extern ${CMAKE_BINARY_DIR}
++    PRIVATE ${CMAKE_CURRENT_SOURCE_DIR}/../extern ${CMAKE_CURRENT_BINARY_DIR}
      PUBLIC ${CMAKE_CURRENT_SOURCE_DIR} ${INCLUDE_DIR} ${CMAKE_CURRENT_SOURCE_DIR}/../extern/spdlog/include ${CMAKE_CURRENT_SOURCE_DIR}/../extern/stb
  )
  
-diff --git a/libultraship/src/core/Context.cpp b/libultraship/src/core/Context.cpp
-index 776333e..fa546e6 100644
---- a/libultraship/src/core/Context.cpp
-+++ b/libultraship/src/core/Context.cpp
-@@ -14,6 +14,7 @@
+diff --git a/src/Context.cpp b/src/Context.cpp
+index cddeaf3..a239ce6 100644
+--- a/src/Context.cpp
++++ b/src/Context.cpp
+@@ -12,6 +12,7 @@
  #elif defined(__WIIU__)
  #include "port/wiiu/WiiUImpl.h"
  #endif
@@ -35,7 +34,7 @@ index 776333e..fa546e6 100644
  
  namespace LUS {
  std::weak_ptr<Context> Context::mContext;
-@@ -281,6 +282,18 @@ std::string Context::GetShortName() {
+@@ -254,6 +255,18 @@ std::string Context::GetShortName() {
  }
  
  std::string Context::GetAppBundlePath() {
@@ -54,7 +53,7 @@ index 776333e..fa546e6 100644
  #ifdef __APPLE__
      FolderManager folderManager;
      return folderManager.getMainBundlePath();
-@@ -291,6 +304,7 @@ std::string Context::GetAppBundlePath() {
+@@ -264,6 +277,7 @@ std::string Context::GetAppBundlePath() {
      if (fpath != NULL) {
          return std::string(fpath);
      }
@@ -62,7 +61,7 @@ index 776333e..fa546e6 100644
  #endif
  
      return ".";
-@@ -304,6 +318,13 @@ std::string Context::GetAppDirectoryPath() {
+@@ -277,6 +291,13 @@ std::string Context::GetAppDirectoryPath() {
      }
  #endif
  
@@ -76,11 +75,12 @@ index 776333e..fa546e6 100644
      return ".";
  }
  
-@@ -315,7 +336,24 @@ std::string Context::GetPathRelativeToAppDirectory(const char* path) {
+@@ -287,4 +308,21 @@ std::string Context::GetPathRelativeToAppBundle(const std::string path) {
+ std::string Context::GetPathRelativeToAppDirectory(const std::string path) {
      return GetAppDirectoryPath() + "/" + path;
  }
- 
-+std::string Context::FindFileFromAllAppDirectories(const char* path) {
++
++std::string Context::FindFileFromAllAppDirectories(const std::string path) {
 +    std::string fpath;
 +
 +    // app configuration dir (eg. ~/.local/share)
@@ -96,30 +96,31 @@ index 776333e..fa546e6 100644
 +    // current dir
 +    return "./" + std::string(path);
 +}
-+
- bool Context::DoesOtrFileExist() {
-     return mOtrFileExists;
- }
--} // namespace LUS
-\ No newline at end of file
-+} // namespace LUS
-diff --git a/libultraship/src/core/Context.h b/libultraship/src/core/Context.h
-index c32f4dd..a9f1639 100644
---- a/libultraship/src/core/Context.h
-+++ b/libultraship/src/core/Context.h
-@@ -26,6 +26,7 @@ class Context {
+ } // namespace LUS
+diff --git a/src/Context.h b/src/Context.h
+index 4ba7468..e1269c2 100644
+--- a/src/Context.h
++++ b/src/Context.h
+@@ -29,6 +29,7 @@ class Context {
      static std::string GetAppDirectoryPath();
-     static std::string GetPathRelativeToAppDirectory(const char* path);
-     static std::string GetPathRelativeToAppBundle(const char* path);
-+    static std::string FindFileFromAllAppDirectories(const char* path);
- 
-     Context(std::string name, std::string shortName);
+     static std::string GetPathRelativeToAppDirectory(const std::string path);
+     static std::string GetPathRelativeToAppBundle(const std::string path);
++    static std::string FindFileFromAllAppDirectories(const std::string path);
  
-diff --git a/libultraship/src/core/libultra/os.cpp b/libultraship/src/core/libultra/os.cpp
-index 9058fe1..7d9387e 100644
---- a/libultraship/src/core/libultra/os.cpp
-+++ b/libultraship/src/core/libultra/os.cpp
-@@ -21,8 +21,8 @@ int32_t osContInit(OSMesgQueue* mq, uint8_t* controllerBits, OSContStatus* statu
+     Context(std::string name, std::string shortName, std::string configFilePath);
+     ~Context();
+diff --git a/src/install_config.h.in b/src/install_config.h.in
+new file mode 100644
+index 0000000..029753c
+--- /dev/null
++++ b/src/install_config.h.in
+@@ -0,0 +1 @@
++#cmakedefine CMAKE_INSTALL_PREFIX "@CMAKE_INSTALL_PREFIX@"
+diff --git a/src/public/libultra/os.cpp b/src/public/libultra/os.cpp
+index 2025557..8bedf13 100644
+--- a/src/public/libultra/os.cpp
++++ b/src/public/libultra/os.cpp
+@@ -14,8 +14,8 @@ int32_t osContInit(OSMesgQueue* mq, uint8_t* controllerBits, OSContStatus* statu
      }
  
  #ifndef __SWITCH__
@@ -130,17 +131,10 @@ index 9058fe1..7d9387e 100644
      if (mappingsAdded >= 0) {
          SPDLOG_INFO("Added SDL game controllers from \"{}\" ({})", controllerDb, mappingsAdded);
      } else {
-@@ -90,4 +90,4 @@ int32_t osRecvMesg(OSMesgQueue* mq, OSMesg* msg, int32_t flag) {
+@@ -78,4 +78,4 @@ int32_t osRecvMesg(OSMesgQueue* mq, OSMesg* msg, int32_t flag) {
      mq->validCount--;
      return 0;
  }
 -}
 \ No newline at end of file
-+}
-diff --git a/libultraship/src/install_config.h.in b/libultraship/src/install_config.h.in
-new file mode 100644
-index 0000000..029753c
---- /dev/null
-+++ b/libultraship/src/install_config.h.in
-@@ -0,0 +1 @@
-+#cmakedefine CMAKE_INSTALL_PREFIX "@CMAKE_INSTALL_PREFIX@"
++}
\ No newline at end of file
diff --git a/pkgs/games/shipwright/soh-misc-otr-patches.patch b/pkgs/games/shipwright/soh-misc-otr-patches.patch
index 2be31092e285..3ce7656955f7 100644
--- a/pkgs/games/shipwright/soh-misc-otr-patches.patch
+++ b/pkgs/games/shipwright/soh-misc-otr-patches.patch
@@ -1,21 +1,21 @@
 diff --git a/soh/soh/Extractor/Extract.cpp b/soh/soh/Extractor/Extract.cpp
-index a9ddc4f4..f6d45fe2 100644
+index 143a8638..063a63da 100644
 --- a/soh/soh/Extractor/Extract.cpp
 +++ b/soh/soh/Extractor/Extract.cpp
-@@ -490,28 +490,27 @@ const char* Extractor::GetZapdVerStr() const {
+@@ -498,28 +498,27 @@ const char* Extractor::GetZapdVerStr() const {
  
  extern "C" int zapd_main(int argc, char** argv);
  
 -bool Extractor::CallZapd() {
 +bool Extractor::CallZapd(std::string &assetPath) {
      constexpr int argc = 16;
--    char xmlPath[100];
--    char confPath[100];
+-    char xmlPath[1024];
+-    char confPath[1024];
      std::array<const char*, argc> argv;
      const char* version = GetZapdVerStr();
  
--    snprintf(xmlPath, 100, "assets/extractor/xmls/%s", version);
--    snprintf(confPath, 100, "assets/extractor/Config_%s.xml", version);
+-    snprintf(xmlPath, 1024, "assets/extractor/xmls/%s", version);
+-    snprintf(confPath, 1024, "assets/extractor/Config_%s.xml", version);
 +    std::string xmlPath = assetPath + "/assets/extractor/xmls/" + version;
 +    std::string confPath = assetPath + "/assets/extractor/Config_" + version + ".xml";
 +    std::string fileListsPath = assetPath + "/assets/extractor/filelists";
@@ -53,10 +53,10 @@ index e4eb2e5b..3c95b025 100644
  };
  #endif
 diff --git a/soh/soh/OTRGlobals.cpp b/soh/soh/OTRGlobals.cpp
-index d192de6a..cc516085 100644
+index 3a75545a..bb4f5372 100644
 --- a/soh/soh/OTRGlobals.cpp
 +++ b/soh/soh/OTRGlobals.cpp
-@@ -201,11 +201,11 @@ const char* constCameraStrings[] = {
+@@ -205,11 +205,11 @@ const char* constCameraStrings[] = {
  
  OTRGlobals::OTRGlobals() {
      std::vector<std::string> OTRFiles;
@@ -70,7 +70,7 @@ index d192de6a..cc516085 100644
      if (std::filesystem::exists(ootPath)) {
          OTRFiles.push_back(ootPath);
      }
-@@ -213,7 +213,7 @@ OTRGlobals::OTRGlobals() {
+@@ -217,7 +217,7 @@ OTRGlobals::OTRGlobals() {
      if (std::filesystem::exists(sohOtrPath)) {
          OTRFiles.push_back(sohOtrPath);
      }
@@ -79,7 +79,7 @@ index d192de6a..cc516085 100644
      if (patchesPath.length() > 0 && std::filesystem::exists(patchesPath)) {
          if (std::filesystem::is_directory(patchesPath)) {
              for (const auto& p : std::filesystem::recursive_directory_iterator(patchesPath)) {
-@@ -709,8 +709,10 @@ extern "C" void OTRExtScanner() {
+@@ -714,8 +714,16 @@ extern "C" void OTRExtScanner() {
  
  extern "C" void InitOTR() {
  #if not defined (__SWITCH__) && not defined(__WIIU__)
@@ -88,11 +88,17 @@ index d192de6a..cc516085 100644
 +    if (!std::filesystem::exists(LUS::Context::FindFileFromAllAppDirectories("oot-mq.otr")) &&
 +        !std::filesystem::exists(LUS::Context::FindFileFromAllAppDirectories("oot.otr"))){
 +        std::string exporterAssetPath = LUS::Context::GetAppBundlePath();
++        // if soh-otr-exporter is not installed:
++        if (!std::filesystem::exists(exporterAssetPath + "/assets/extractor")) {
++            Extractor::ShowErrorBox("Error", "No OTR files found. Cannot create OTR file without the files needed for the exporter.\n"
++                "Please install soh-otr-exporter[-git] and proceed to rerun this program. Exiting now...");
++            exit(1);
++        }
 +
          bool generatedOtrIsMQ = false;
          if (Extractor::ShowYesNoBox("No OTR Files", "No OTR files found. Generate one now?") == IDYES) {
              Extractor extract;
-@@ -718,7 +720,7 @@ extern "C" void InitOTR() {
+@@ -723,7 +731,7 @@ extern "C" void InitOTR() {
                  Extractor::ShowErrorBox("Error", "An error occured, no OTR file was generated. Exiting...");
                  exit(1);
              }
@@ -101,7 +107,7 @@ index d192de6a..cc516085 100644
              generatedOtrIsMQ = extract.IsMasterQuest();
          } else {
              exit(1);
-@@ -728,7 +730,7 @@ extern "C" void InitOTR() {
+@@ -733,9 +741,17 @@ extern "C" void InitOTR() {
              if (!extract.Run(generatedOtrIsMQ ? RomSearchMode::Vanilla : RomSearchMode::MQ)) {
                  Extractor::ShowErrorBox("Error", "An error occured, an OTR file may have been generated by a different step. Continuing...");
              } else {
@@ -109,11 +115,14 @@ index d192de6a..cc516085 100644
 +                extract.CallZapd(exporterAssetPath);
              }
          }
++
++        // copy OTR to app configuration path
++        if (std::filesystem::exists("oot-mq.otr")) {
++            std::filesystem::copy("oot-mq.otr", LUS::Context::GetAppDirectoryPath());
++        }
++        if (std::filesystem::exists("oot.otr")) {
++            std::filesystem::copy("oot.otr", LUS::Context::GetAppDirectoryPath());
++        }
      }
-@@ -2018,4 +2020,4 @@ extern "C" void Gfx_RegisterBlendedTexture(const char* name, u8* mask, u8* repla
- 
- extern "C" void SaveManager_ThreadPoolWait() {
-     SaveManager::Instance->ThreadPoolWait();
--}
-\ No newline at end of file
-+}
+ #endif
+ 
\ No newline at end of file
