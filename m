From: "eyjhb" <eyjhbb@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] androidenv: update generated files
Date: Wed, 19 Aug 2020 14:44:41 +0000
Message-ID: <95805.patch.af213d104e5e@nixpkgs.nixlore.dev>
In-Reply-To: <95805@nixpkgs.nixlore.dev>
References: <95805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95805/commits/af213d104e5e8750544773d0e1f353d5452ec916
X-GitHub-Login: eyJhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../mobile/androidenv/generated/addons.nix    |  44 +-
 .../mobile/androidenv/generated/packages.nix  | 539 ++++++++++--------
 .../generated/system-images-android-tv.nix    |  22 +-
 .../system-images-android-wear-cn.nix         |   2 +-
 .../generated/system-images-android-wear.nix  |   2 +-
 .../generated/system-images-android.nix       |  46 +-
 .../generated/system-images-google_apis.nix   | 146 ++---
 .../system-images-google_apis_playstore.nix   | 100 +++-
 8 files changed, 546 insertions(+), 355 deletions(-)

diff --git a/pkgs/development/mobile/androidenv/generated/addons.nix b/pkgs/development/mobile/androidenv/generated/addons.nix
index 23a55595cce0..8a84c73ce7b0 100644
--- a/pkgs/development/mobile/androidenv/generated/addons.nix
+++ b/pkgs/development/mobile/androidenv/generated/addons.nix
@@ -369,44 +369,6 @@
   extras = {
     
 
-    "extras;android;gapid;1" = {
-      name = "extras-android-gapid-1";
-      path = "extras/android/gapid/1";
-      revision = "1.0.3";
-      displayName = "GPU Debugging tools";
-      archives = {
-      linux = fetchurl {
-          url = "https://dl.google.com/android/repository/gapid_r01_linux.zip";
-          sha1 = "7c9ef7544cf0aea030bcc29bd8e12c04fd53e653";
-        };
-      macosx = fetchurl {
-          url = "https://dl.google.com/android/repository/gapid_r01_osx.zip";
-          sha1 = "597eb271349d890566274861eba2770a84ee4c69";
-        };
-      
-      };
-    };
-    
-
-    "extras;android;gapid;3" = {
-      name = "extras-android-gapid-3";
-      path = "extras/android/gapid/3";
-      revision = "3.1.0";
-      displayName = "GPU Debugging tools";
-      archives = {
-      linux = fetchurl {
-          url = "https://dl.google.com/android/repository/gapid_2994895_linux.zip";
-          sha1 = "e40371ba191f617e4e79bc760d0ab2948ba8cf46";
-        };
-      macosx = fetchurl {
-          url = "https://dl.google.com/android/repository/gapid_2994895_osx.zip";
-          sha1 = "ad86a2350b7b9908300277bf03d41649659de384";
-        };
-      
-      };
-    };
-    
-
     "extras;android;m2repository" = {
       name = "extras-android-m2repository";
       path = "extras/android/m2repository";
@@ -426,7 +388,7 @@
     "extras;google;Android_Emulator_Hypervisor_Driver" = {
       name = "extras-google-Android_Emulator_Hypervisor_Driver";
       path = "extras/google/Android_Emulator_Hypervisor_Driver";
-      revision = "1.4.0";
+      revision = "1.5.0";
       displayName = "Android Emulator Hypervisor Driver for AMD Processors (installer)";
       archives = {
       
@@ -616,7 +578,7 @@
     "extras;google;usb_driver" = {
       name = "extras-google-usb_driver";
       path = "extras/google/usb_driver";
-      revision = "12";
+      revision = "13";
       displayName = "Google USB Driver";
       archives = {
       
@@ -1089,4 +1051,4 @@
     
   };
 }
-  
+  
\ No newline at end of file
diff --git a/pkgs/development/mobile/androidenv/generated/packages.nix b/pkgs/development/mobile/androidenv/generated/packages.nix
index 4ac14c419edd..db0484638ec9 100644
--- a/pkgs/development/mobile/androidenv/generated/packages.nix
+++ b/pkgs/development/mobile/androidenv/generated/packages.nix
@@ -592,44 +592,6 @@
     };
   };
   
-  "build-tools"."26.0.0-rc1" = {
-    
-    name = "build-tools";
-    path = "build-tools/26.0.0-rc1";
-    revision = "26.0.0-rc1";
-    displayName = "Android SDK Build-Tools 26-rc1";
-    archives = {
-      linux = fetchurl {
-        url = "https://dl.google.com/android/repository/build-tools_r26-rc1-linux.zip";
-        sha1 = "8cd6388dc96db2d7a49d06159cf990d3bbc78d04";
-      };
-      macosx = fetchurl {
-        url = "https://dl.google.com/android/repository/build-tools_r26-rc1-macosx.zip";
-        sha1 = "5c5a1de7d5f4f000d36ae349229fe0be846d6137";
-      };
-      
-    };
-  };
-  
-  "build-tools"."26.0.0-rc2" = {
-    
-    name = "build-tools";
-    path = "build-tools/26.0.0-rc2";
-    revision = "26.0.0-rc2";
-    displayName = "Android SDK Build-Tools 26-rc2";
-    archives = {
-      linux = fetchurl {
-        url = "https://dl.google.com/android/repository/build-tools_r26-rc2-linux.zip";
-        sha1 = "629bbd8d2e415bf64871fb0b4c0540fd6d0347a0";
-      };
-      macosx = fetchurl {
-        url = "https://dl.google.com/android/repository/build-tools_r26-rc2-macosx.zip";
-        sha1 = "cb1eb738a1f7003025af267a9b8cc2d259533c70";
-      };
-      
-    };
-  };
-  
   "build-tools"."26.0.1" = {
     
     name = "build-tools";
@@ -1010,20 +972,58 @@
     };
   };
   
-  "build-tools"."30.0.0-rc1" = {
+  "build-tools"."30.0.0" = {
+    
+    name = "build-tools";
+    path = "build-tools/30.0.0";
+    revision = "30.0.0";
+    displayName = "Android SDK Build-Tools 30";
+    archives = {
+      linux = fetchurl {
+        url = "https://dl.google.com/android/repository/build-tools_r30-linux.zip";
+        sha1 = "5bdda303b7aba4073dd2aeb8003b6b0b57098021";
+      };
+      macosx = fetchurl {
+        url = "https://dl.google.com/android/repository/build-tools_r30-macosx.zip";
+        sha1 = "80b06ce5fa4af2ed14db343a8131af658dda79a8";
+      };
+      
+    };
+  };
+  
+  "build-tools"."30.0.1" = {
     
     name = "build-tools";
-    path = "build-tools/30.0.0-rc1";
-    revision = "30.0.0-rc1";
-    displayName = "Android SDK Build-Tools 30-rc1";
+    path = "build-tools/30.0.1";
+    revision = "30.0.1";
+    displayName = "Android SDK Build-Tools 30.0.1";
     archives = {
       linux = fetchurl {
-        url = "https://dl.google.com/android/repository/build-tools_r30-rc1-linux.zip";
-        sha1 = "afcb370bb6956bbf9e90557230088a3e1417e8a8";
+        url = "https://dl.google.com/android/repository/build-tools_r30.0.1-linux.zip";
+        sha1 = "dae27b63a53f3c71a23a2e9517d435f79ce7975b";
+      };
+      macosx = fetchurl {
+        url = "https://dl.google.com/android/repository/build-tools_r30.0.1-macosx.zip";
+        sha1 = "b62ccd6d6468a374b7c8e641c3751bc929a89397";
       };
+      
+    };
+  };
+  
+  "build-tools"."30.0.2" = {
+    
+    name = "build-tools";
+    path = "build-tools/30.0.2";
+    revision = "30.0.2";
+    displayName = "Android SDK Build-Tools 30.0.2";
+    archives = {
       macosx = fetchurl {
-        url = "https://dl.google.com/android/repository/build-tools_r30-rc1-macosx.zip";
-        sha1 = "2761a0ea9466685aaaf93e85bf8bd47575bc91b8";
+        url = "https://dl.google.com/android/repository/5a6ceea22103d8dec989aefcef309949c0c42f1d.build-tools_r30.0.2-macosx.zip";
+        sha1 = "6b0166d1f4b0b3d496c0dde660145dfa7898095f";
+      };
+      linux = fetchurl {
+        url = "https://dl.google.com/android/repository/build-tools_r30.0.2-linux.zip";
+        sha1 = "363632ff8f7a198bf9fa94e3b9e0db6927bf373d";
       };
       
     };
@@ -1086,191 +1086,202 @@
     };
   };
   
-  "docs"."1" = {
+  "cmdline-tools"."2.0" = {
     
-    name = "docs";
-    path = "docs";
-    revision = "1";
-    displayName = "Documentation for Android SDK";
+    name = "cmdline-tools";
+    path = "cmdline-tools/2.0";
+    revision = "2.0";
+    displayName = "Android SDK Command-line Tools";
     archives = {
-      
-        all = fetchurl {
-          url = "https://dl.google.com/android/repository/docs-24_r01.zip";
-          sha1 = "eef58238949ee9544876cb3e002f2d58e4ee7b5d";
-        };
+      linux = fetchurl {
+        url = "https://dl.google.com/android/repository/commandlinetools-linux-6514223_latest.zip";
+        sha1 = "14b2114c6eae9e10686a18138d2bb468c46f8e0c";
+      };
+      macosx = fetchurl {
+        url = "https://dl.google.com/android/repository/commandlinetools-mac-6514223_latest.zip";
+        sha1 = "a69c4493c4c919698989484bf0ea684550ec5217";
+      };
       
     };
   };
   
-  "emulator"."30.0.0".macosx = {
+  "cmdline-tools"."2.1" = {
     
-    name = "emulator";
-    path = "emulator";
-    revision = "30.0.0";
-    displayName = "Android Emulator";
+    name = "cmdline-tools";
+    path = "cmdline-tools/2.1";
+    revision = "2.1";
+    displayName = "Android SDK Command-line Tools";
     archives = {
-      macosx = fetchurl {
-        url = "https://dl.google.com/android/repository/emulator-darwin-6203977.zip";
-        sha1 = "3bb965869577be4e62dec053de34c279f5024a12";
-      };
       linux = fetchurl {
-        url = "https://dl.google.com/android/repository/emulator-linux-6203977.zip";
-        sha1 = "356cac370c03460ca82166464de7ecd7da1f4a49";
+        url = "https://dl.google.com/android/repository/commandlinetools-linux-6609375_latest.zip";
+        sha1 = "9172381ff070ee2a416723c1989770cf4b0d1076";
+      };
+      macosx = fetchurl {
+        url = "https://dl.google.com/android/repository/commandlinetools-mac-6609375_latest.zip";
+        sha1 = "c0c6bb9f1970bfadeaac623dfabf22c3e56baaec";
       };
       
     };
   };
   
-  "emulator"."28.0.25".windows = {
+  "cmdline-tools"."3.0-rc01" = {
     
-    name = "emulator";
-    path = "emulator";
-    revision = "28.0.25";
-    displayName = "Android Emulator";
+    name = "cmdline-tools";
+    path = "cmdline-tools/3.0-beta01";
+    revision = "3.0-rc01";
+    displayName = "Android SDK Command-line Tools";
     archives = {
+      linux = fetchurl {
+        url = "https://dl.google.com/android/repository/commandlinetools-linux-6604631_latest.zip";
+        sha1 = "d0626de9a4749c35219b7e845fcbb86798d70e14";
+      };
+      macosx = fetchurl {
+        url = "https://dl.google.com/android/repository/commandlinetools-mac-6604631_latest.zip";
+        sha1 = "c81a080c47c1787ee421aa29a9e64995da170667";
+      };
       
     };
   };
   
-  "emulator"."30.0.3".linux = {
+  "emulator"."30.0.12".macosx = {
     
     name = "emulator";
     path = "emulator";
-    revision = "30.0.3";
+    revision = "30.0.12";
     displayName = "Android Emulator";
     archives = {
+      macosx = fetchurl {
+        url = "https://dl.google.com/android/repository/emulator-darwin-6466327.zip";
+        sha1 = "adc72a012a6092f52a5378f1cf94ec133eb0dfc8";
+      };
       linux = fetchurl {
-        url = "https://dl.google.com/android/repository/emulator-linux-6258612.zip";
-        sha1 = "a891e1532443a55c3ce9986b484effdabd842f8e";
+        url = "https://dl.google.com/android/repository/emulator-linux-6466327.zip";
+        sha1 = "f3fba6f62230625fc5dc4b412ab871e7e427ad1b";
       };
       
     };
   };
   
-  "emulator"."30.0.2".macosx = {
+  "emulator"."28.0.25".windows = {
     
     name = "emulator";
     path = "emulator";
-    revision = "30.0.2";
+    revision = "28.0.25";
     displayName = "Android Emulator";
     archives = {
-      macosx = fetchurl {
-        url = "https://dl.google.com/android/repository/emulator-darwin-6237347.zip";
-        sha1 = "702b6a050a230b3b45f667867f6fc99b3f973d9a";
-      };
       
     };
   };
   
-  "lldb"."2.0.2558144" = {
+  "emulator"."30.0.26".macosx = {
     
-    name = "lldb";
-    path = "lldb/2.0";
-    revision = "2.0.2558144";
-    displayName = "LLDB 2.0";
+    name = "emulator";
+    path = "emulator";
+    revision = "30.0.26";
+    displayName = "Android Emulator";
     archives = {
       macosx = fetchurl {
-        url = "https://dl.google.com/android/repository/lldb-2.0.2558144-darwin-x86_64.zip";
-        sha1 = "d92e2f4c8284413eed4f27986e62b167d947033c";
+        url = "https://dl.google.com/android/repository/emulator-darwin-6755297.zip";
+        sha1 = "1ef789966a8d0ec1b1ae560cd89b41c7cefc19b2";
       };
       linux = fetchurl {
-        url = "https://dl.google.com/android/repository/lldb-2.0.2558144-linux-x86_64.zip";
-        sha1 = "e7060d9b2ba58b28fd7b1a0ea85a151c8371a326";
+        url = "https://dl.google.com/android/repository/emulator-linux-6755297.zip";
+        sha1 = "b20bda74ec9656028d9c249bd58512450d71c2b8";
       };
       
     };
   };
   
-  "lldb"."2.1.2852477" = {
+  "ndk-bundle"."21.3.6528147" = {
     
-    name = "lldb";
-    path = "lldb/2.1";
-    revision = "2.1.2852477";
-    displayName = "LLDB 2.1";
+    name = "ndk-bundle";
+    path = "ndk-bundle";
+    revision = "21.3.6528147";
+    displayName = "NDK";
     archives = {
       macosx = fetchurl {
-        url = "https://dl.google.com/android/repository/lldb-2.1.2852477-darwin-x86_64.zip";
-        sha1 = "d1e33880a53f1aa8c7e73534adef83a06f091185";
+        url = "https://dl.google.com/android/repository/android-ndk-r21d-darwin-x86_64.zip";
+        sha1 = "ef06c9f9d7efd6f243eb3c05ac440562ae29ae12";
       };
       linux = fetchurl {
-        url = "https://dl.google.com/android/repository/lldb-2.1.2852477-linux-x86_64.zip";
-        sha1 = "eb9b96d320210fdfe82495b0597ad43e77f1c240";
+        url = "https://dl.google.com/android/repository/android-ndk-r21d-linux-x86_64.zip";
+        sha1 = "bcf4023eb8cb6976a4c7cff0a8a8f145f162bf4d";
       };
       
     };
   };
   
-  "lldb"."2.2.3271982" = {
+  "ndk-bundle"."21.2.6472646" = {
     
-    name = "lldb";
-    path = "lldb/2.2";
-    revision = "2.2.3271982";
-    displayName = "LLDB 2.2";
+    name = "ndk-bundle";
+    path = "ndk-bundle";
+    revision = "21.2.6472646";
+    displayName = "NDK";
     archives = {
       macosx = fetchurl {
-        url = "https://dl.google.com/android/repository/lldb-2.2.3271982-darwin-x86_64.zip";
-        sha1 = "62089f4e35775e6cedb82d1fa377fdc1de898005";
+        url = "https://dl.google.com/android/repository/android-ndk-r21c-darwin-x86_64.zip";
+        sha1 = "c42a836f6697a4ef8b927813d5f7dd12e974cfba";
       };
       linux = fetchurl {
-        url = "https://dl.google.com/android/repository/lldb-2.2.3271982-linux-x86_64.zip";
-        sha1 = "413649617d97dd9ef163528f64c0500e1b7c4113";
+        url = "https://dl.google.com/android/repository/android-ndk-r21c-linux-x86_64.zip";
+        sha1 = "c81a5bcb4672a18d3647bf6898cd4dbcb978d0e8";
       };
       
     };
   };
   
-  "lldb"."2.3.3614996" = {
+  "ndk-bundle"."21.1.6352462" = {
     
-    name = "lldb";
-    path = "lldb/2.3";
-    revision = "2.3.3614996";
-    displayName = "LLDB 2.3";
+    name = "ndk-bundle";
+    path = "ndk-bundle";
+    revision = "21.1.6352462";
+    displayName = "NDK";
     archives = {
       macosx = fetchurl {
-        url = "https://dl.google.com/android/repository/lldb-2.3.3614996-darwin-x86_64.zip";
-        sha1 = "6b0df112c7b9fa41654497fde2fcce990c831e52";
+        url = "https://dl.google.com/android/repository/android-ndk-r21b-darwin-x86_64.zip";
+        sha1 = "e1de2f749c5c32ae991c3ccaabfcdf7688ee221f";
       };
       linux = fetchurl {
-        url = "https://dl.google.com/android/repository/lldb-2.3.3614996-linux-x86_64.zip";
-        sha1 = "d7abe655650efe9f6989df31835fa3b3f95c2d13";
+        url = "https://dl.google.com/android/repository/android-ndk-r21b-linux-x86_64.zip";
+        sha1 = "50250fcba479de477b45801e2699cca47f7e1267";
       };
       
     };
   };
   
-  "lldb"."3.0.4213617" = {
+  "ndk-bundle"."21.1.6363665-rc3" = {
     
-    name = "lldb";
-    path = "lldb/3.0";
-    revision = "3.0.4213617";
-    displayName = "LLDB 3.0";
+    name = "ndk-bundle";
+    path = "ndk-bundle";
+    revision = "21.1.6363665-rc3";
+    displayName = "NDK";
     archives = {
       macosx = fetchurl {
-        url = "https://dl.google.com/android/repository/lldb-3.0.4213617-darwin-x86_64.zip";
-        sha1 = "2492651690a215317b86c755cd4d584ec9838677";
+        url = "https://dl.google.com/android/repository/android-ndk-r21b-beta3-darwin-x86_64.zip";
+        sha1 = "767f722c14dd27a22b17903e09b768407131129e";
       };
       linux = fetchurl {
-        url = "https://dl.google.com/android/repository/lldb-3.0.4213617-linux-x86_64.zip";
-        sha1 = "61d49b6a58953faa61546d631409af5f60d8d9db";
+        url = "https://dl.google.com/android/repository/android-ndk-r21b-beta3-linux-x86_64.zip";
+        sha1 = "29139085aa402d6b27d4394c30e797f814876d1e";
       };
       
     };
   };
   
-  "lldb"."3.1.4508709" = {
+  "ndk-bundle"."21.1.6273396-rc2" = {
     
-    name = "lldb";
-    path = "lldb/3.1";
-    revision = "3.1.4508709";
-    displayName = "LLDB 3.1";
+    name = "ndk-bundle";
+    path = "ndk-bundle";
+    revision = "21.1.6273396-rc2";
+    displayName = "NDK";
     archives = {
       macosx = fetchurl {
-        url = "https://dl.google.com/android/repository/lldb-3.1.4508709-darwin-x86_64.zip";
-        sha1 = "2b37aa55b81a7e5b8a369febf1ac0bad6c7c5d58";
+        url = "https://dl.google.com/android/repository/android-ndk-r21b-beta2-darwin-x86_64.zip";
+        sha1 = "41110daad93e6a9a3662d7dd2fb233b21be3d27e";
       };
       linux = fetchurl {
-        url = "https://dl.google.com/android/repository/lldb-3.1.4508709-linux-x86_64.zip";
-        sha1 = "462711c9ee94fec9ff8be5fa8180afec04d1af6f";
+        url = "https://dl.google.com/android/repository/android-ndk-r21b-beta2-linux-x86_64.zip";
+        sha1 = "b9a6463ab72ad183c89e5316f0c5493f64b54966";
       };
       
     };
@@ -1732,6 +1743,101 @@
     };
   };
   
+  "ndk"."21.1.6273396-rc2" = {
+    
+    name = "ndk";
+    path = "ndk/21.1.6273396";
+    revision = "21.1.6273396-rc2";
+    displayName = "NDK (Side by side) 21.1.6273396";
+    archives = {
+      macosx = fetchurl {
+        url = "https://dl.google.com/android/repository/android-ndk-r21b-beta2-darwin-x86_64.zip";
+        sha1 = "41110daad93e6a9a3662d7dd2fb233b21be3d27e";
+      };
+      linux = fetchurl {
+        url = "https://dl.google.com/android/repository/android-ndk-r21b-beta2-linux-x86_64.zip";
+        sha1 = "b9a6463ab72ad183c89e5316f0c5493f64b54966";
+      };
+      
+    };
+  };
+  
+  "ndk"."21.1.6352462" = {
+    
+    name = "ndk";
+    path = "ndk/21.1.6352462";
+    revision = "21.1.6352462";
+    displayName = "NDK (Side by side) 21.1.6352462";
+    archives = {
+      macosx = fetchurl {
+        url = "https://dl.google.com/android/repository/android-ndk-r21b-darwin-x86_64.zip";
+        sha1 = "e1de2f749c5c32ae991c3ccaabfcdf7688ee221f";
+      };
+      linux = fetchurl {
+        url = "https://dl.google.com/android/repository/android-ndk-r21b-linux-x86_64.zip";
+        sha1 = "50250fcba479de477b45801e2699cca47f7e1267";
+      };
+      
+    };
+  };
+  
+  "ndk"."21.1.6363665-rc3" = {
+    
+    name = "ndk";
+    path = "ndk/21.1.6363665";
+    revision = "21.1.6363665-rc3";
+    displayName = "NDK (Side by side) 21.1.6363665";
+    archives = {
+      macosx = fetchurl {
+        url = "https://dl.google.com/android/repository/android-ndk-r21b-beta3-darwin-x86_64.zip";
+        sha1 = "767f722c14dd27a22b17903e09b768407131129e";
+      };
+      linux = fetchurl {
+        url = "https://dl.google.com/android/repository/android-ndk-r21b-beta3-linux-x86_64.zip";
+        sha1 = "29139085aa402d6b27d4394c30e797f814876d1e";
+      };
+      
+    };
+  };
+  
+  "ndk"."21.2.6472646" = {
+    
+    name = "ndk";
+    path = "ndk/21.2.6472646";
+    revision = "21.2.6472646";
+    displayName = "NDK (Side by side) 21.2.6472646";
+    archives = {
+      macosx = fetchurl {
+        url = "https://dl.google.com/android/repository/android-ndk-r21c-darwin-x86_64.zip";
+        sha1 = "c42a836f6697a4ef8b927813d5f7dd12e974cfba";
+      };
+      linux = fetchurl {
+        url = "https://dl.google.com/android/repository/android-ndk-r21c-linux-x86_64.zip";
+        sha1 = "c81a5bcb4672a18d3647bf6898cd4dbcb978d0e8";
+      };
+      
+    };
+  };
+  
+  "ndk"."21.3.6528147" = {
+    
+    name = "ndk";
+    path = "ndk/21.3.6528147";
+    revision = "21.3.6528147";
+    displayName = "NDK (Side by side) 21.3.6528147";
+    archives = {
+      macosx = fetchurl {
+        url = "https://dl.google.com/android/repository/android-ndk-r21d-darwin-x86_64.zip";
+        sha1 = "ef06c9f9d7efd6f243eb3c05ac440562ae29ae12";
+      };
+      linux = fetchurl {
+        url = "https://dl.google.com/android/repository/android-ndk-r21d-linux-x86_64.zip";
+        sha1 = "bcf4023eb8cb6976a4c7cff0a8a8f145f162bf4d";
+      };
+      
+    };
+  };
+  
   "patcher"."1" = {
     
     name = "patcher";
@@ -1741,27 +1847,27 @@
     archives = {
       
         all = fetchurl {
-          url = "https://dl.google.com/android/repository/3534162-studio.sdk-patcher.zip";
+          url = !https://dl.google.com/android/repository/3534162-studio.sdk-patcher.zip";
           sha1 = "046699c5e2716ae11d77e0bad814f7f33fab261e";
         };
       
     };
   };
   
-  "platform-tools"."29.0.6" = {
+  "platform-tools"."30.0.4" = {
     
     name = "platform-tools";
     path = "platform-tools";
-    revision = "29.0.6";
+    revision = "30.0.4";
     displayName = "Android SDK Platform-Tools";
     archives = {
       macosx = fetchurl {
-        url = "https://dl.google.com/android/repository/platform-tools_r29.0.6-darwin.zip";
-        sha1 = "3232179dce22d8a6332018729026ed39f5d5cd0b";
+        url = "https://dl.google.com/android/repository/fbad467867e935dce68a0296b00e6d1e76f15b15.platform-tools_r30.0.4-darwin.zip";
+        sha1 = "af9b6aaa4b1e39ae3709d6c81857991170111366";
       };
       linux = fetchurl {
-        url = "https://dl.google.com/android/repository/platform-tools_r29.0.6-linux.zip";
-        sha1 = "e95ed28330406705d47fe96bafb589be6c1f2f23";
+        url = "https://dl.google.com/android/repository/platform-tools_r30.0.4-linux.zip";
+        sha1 = "ec00457e833806f08ccdf6661273f0696966d947";
       };
       
     };
@@ -1776,7 +1882,7 @@
     archives = {
       
         all = fetchurl {
-          url = "https://dl.google.com/android/repository/android-2.3.3_r02.zip";
+          url = !https://dl.google.com/android/repository/android-2.3.3_r02.zip";
           sha1 = "887e37783ec32f541ea33c2c649dda648e8e6fb3";
         };
       
@@ -1792,7 +1898,7 @@
     archives = {
       
         all = fetchurl {
-          url = "https://dl.google.com/android/repository/android-3.0_r02.zip";
+          url = !https://dl.google.com/android/repository/android-3.0_r02.zip";
           sha1 = "2c7d4bd13f276e76f6bbd87315fe27aba351dd37";
         };
       
@@ -1808,7 +1914,7 @@
     archives = {
       
         all = fetchurl {
-          url = "https://dl.google.com/android/repository/android-3.1_r03.zip";
+          url = !https://dl.google.com/android/repository/android-3.1_r03.zip";
           sha1 = "4a50a6679cd95bb68bb5fc032e754cd7c5e2b1bf";
         };
       
@@ -1824,7 +1930,7 @@
     archives = {
       
         all = fetchurl {
-          url = "https://dl.google.com/android/repository/android-3.2_r01.zip";
+          url = !https://dl.google.com/android/repository/android-3.2_r01.zip";
           sha1 = "6189a500a8c44ae73a439604363de93591163cd9";
         };
       
@@ -1840,7 +1946,7 @@
     archives = {
       
         all = fetchurl {
-          url = "https://dl.google.com/android/repository/android-14_r04.zip";
+          url = !https://dl.google.com/android/repository/android-14_r04.zip";
           sha1 = "d4f1d8fbca25225b5f0e7a0adf0d39c3d6e60b3c";
         };
       
@@ -1856,7 +1962,7 @@
     archives = {
       
         all = fetchurl {
-          url = "https://dl.google.com/android/repository/android-15_r05.zip";
+          url = !https://dl.google.com/android/repository/android-15_r05.zip";
           sha1 = "69ab4c443b37184b2883af1fd38cc20cbeffd0f3";
         };
       
@@ -1872,7 +1978,7 @@
     archives = {
       
         all = fetchurl {
-          url = "https://dl.google.com/android/repository/android-16_r05.zip";
+          url = !https://dl.google.com/android/repository/android-16_r05.zip";
           sha1 = "12a5ce6235a76bc30f62c26bda1b680e336abd07";
         };
       
@@ -1888,7 +1994,7 @@
     archives = {
       
         all = fetchurl {
-          url = "https://dl.google.com/android/repository/android-17_r03.zip";
+          url = !https://dl.google.com/android/repository/android-17_r03.zip";
           sha1 = "dbe14101c06e6cdb34e300393e64e64f8c92168a";
         };
       
@@ -1904,7 +2010,7 @@
     archives = {
       
         all = fetchurl {
-          url = "https://dl.google.com/android/repository/android-18_r03.zip";
+          url = !https://dl.google.com/android/repository/android-18_r03.zip";
           sha1 = "e6b09b3505754cbbeb4a5622008b907262ee91cb";
         };
       
@@ -1920,7 +2026,7 @@
     archives = {
       
         all = fetchurl {
-          url = "https://dl.google.com/android/repository/android-19_r04.zip";
+          url = !https://dl.google.com/android/repository/android-19_r04.zip";
           sha1 = "2ff20d89e68f2f5390981342e009db5a2d456aaa";
         };
       
@@ -1955,7 +2061,7 @@
     archives = {
       
         all = fetchurl {
-          url = "https://dl.google.com/android/repository/android-20_r02.zip";
+          url = !https://dl.google.com/android/repository/android-20_r02.zip";
           sha1 = "a9251f8a3f313ab05834a07a963000927637e01d";
         };
       
@@ -1971,7 +2077,7 @@
     archives = {
       
         all = fetchurl {
-          url = "https://dl.google.com/android/repository/android-21_r02.zip";
+          url = !https://dl.google.com/android/repository/android-21_r02.zip";
           sha1 = "53536556059bb29ae82f414fd2e14bc335a4eb4c";
         };
       
@@ -1987,7 +2093,7 @@
     archives = {
       
         all = fetchurl {
-          url = "https://dl.google.com/android/repository/android-22_r02.zip";
+          url = !https://dl.google.com/android/repository/android-22_r02.zip";
           sha1 = "5d1bd10fea962b216a0dece1247070164760a9fc";
         };
       
@@ -2003,7 +2109,7 @@
     archives = {
       
         all = fetchurl {
-          url = "https://dl.google.com/android/repository/platform-23_r03.zip";
+          url = !https://dl.google.com/android/repository/platform-23_r03.zip";
           sha1 = "027fede3de6aa1649115bbd0bffff30ccd51c9a0";
         };
       
@@ -2019,7 +2125,7 @@
     archives = {
       
         all = fetchurl {
-          url = "https://dl.google.com/android/repository/platform-24_r02.zip";
+          url = !https://dl.google.com/android/repository/platform-24_r02.zip";
           sha1 = "8912da3d4bfe7a9f28f0e5ce92d3a8dc96342aee";
         };
       
@@ -2035,7 +2141,7 @@
     archives = {
       
         all = fetchurl {
-          url = "https://dl.google.com/android/repository/platform-25_r03.zip";
+          url = !https://dl.google.com/android/repository/platform-25_r03.zip";
           sha1 = "00c2c5765e8988504be10a1eb66ed71fcdbd7fe8";
         };
       
@@ -2051,7 +2157,7 @@
     archives = {
       
         all = fetchurl {
-          url = "https://dl.google.com/android/repository/platform-26_r02.zip";
+          url = !https://dl.google.com/android/repository/platform-26_r02.zip";
           sha1 = "e4ae5d7aa557a3c827135838ee400da8443ac4ef";
         };
       
@@ -2067,7 +2173,7 @@
     archives = {
       
         all = fetchurl {
-          url = "https://dl.google.com/android/repository/platform-27_r03.zip";
+          url = !https://dl.google.com/android/repository/platform-27_r03.zip";
           sha1 = "35f747e7e70b2d16e0e4246876be28d15ea1c353";
         };
       
@@ -2083,7 +2189,7 @@
     archives = {
       
         all = fetchurl {
-          url = "https://dl.google.com/android/repository/platform-28_r06.zip";
+          url = !https://dl.google.com/android/repository/platform-28_r06.zip";
           sha1 = "9a4e52b1d55bd2e24216b150aafae2503d3efba6";
         };
       
@@ -2099,8 +2205,8 @@
     archives = {
       
         all = fetchurl {
-          url = "https://dl.google.com/android/repository/platform-29_r04.zip";
-          sha1 = "8d644c39902038e0bd529165d5ba4f5a8607daea";
+          url = !https://dl.google.com/android/repository/platform-29_r05.zip";
+          sha1 = "9d8a7e0ffa5168dbca6c60355b9129c6c7572aff";
         };
       
     };
@@ -2125,6 +2231,22 @@
     };
   };
   
+  "platforms"."30" = {
+    
+    name = "platforms";
+    path = "platforms/android-30";
+    revision = "30";
+    displayName = "Android SDK Platform 30";
+    archives = {
+      
+        all = fetchurl {
+          url = !https://dl.google.com/android/repository/platform-30_r03.zip";
+          sha1 = "e7c6280901dcfa511af098d67dd88c4dfcbc6ea2";
+        };
+      
+    };
+  };
+  
   "platforms"."4" = {
     
     name = "platforms";
@@ -2191,7 +2313,7 @@
     archives = {
       
         all = fetchurl {
-          url = "https://dl.google.com/android/repository/android-2.1_r03.zip";
+          url = !https://dl.google.com/android/repository/android-2.1_r03.zip";
           sha1 = "5ce51b023ac19f8738500b1007a1da5de2349a1e";
         };
       
@@ -2207,7 +2329,7 @@
     archives = {
       
         all = fetchurl {
-          url = "https://dl.google.com/android/repository/android-2.2_r03.zip";
+          url = !https://dl.google.com/android/repository/android-2.2_r03.zip";
           sha1 = "231262c63eefdff8fd0386e9ccfefeb27a8f9202";
         };
       
@@ -2223,43 +2345,27 @@
     archives = {
       
         all = fetchurl {
-          url = "https://dl.google.com/android/repository/android-2.3.1_r02.zip";
+          url = !https://dl.google.com/android/repository/android-2.3.1_r02.zip";
           sha1 = "209f8a7a8b2cb093fce858b8b55fed3ba5206773";
         };
       
     };
   };
   
-  "platforms"."R" = {
-    
-    name = "platforms";
-    path = "platforms/android-R";
-    revision = "R";
-    displayName = "Android SDK Platform R";
-    archives = {
-      
-        all = fetchurl {
-          url = "https://dl.google.com/android/repository/platform-R_r01.zip";
-          sha1 = "f6ce3ef0ec8526550fc3b517bdb29051275bcd1a";
-        };
-      
-    };
-  };
-  
-  "skiaparser"."1-rc02" = {
+  "skiaparser"."3" = {
     
     name = "skiaparser";
     path = "skiaparser/1";
-    revision = "1-rc02";
-    displayName = "Skia Parser Server";
+    revision = "3";
+    displayName = "Layout Inspector image server for API 29-30";
     archives = {
       linux = fetchurl {
-        url = "https://dl.google.com/android/repository/skiaparser-6172737-linux.zip";
-        sha1 = "d2eac6deff2c257d47853251bda5528c96a41720";
+        url = "https://dl.google.com/android/repository/skiaparser-6743343-linux.zip";
+        sha1 = "a006d285d1b8c5f87f0aa54ca31c862c7646bbad";
       };
       macosx = fetchurl {
-        url = "https://dl.google.com/android/repository/skiaparser-6172737-mac.zip";
-        sha1 = "1e3b8da7a4f5e9887479b4e4186db3cb22422c82";
+        url = "https://dl.google.com/android/repository/skiaparser-6743343-mac.zip";
+        sha1 = "f12d4bc223112b82bcc30fa4ef0703abeb9cb0e9";
       };
       
     };
@@ -2274,7 +2380,7 @@
     archives = {
       
         all = fetchurl {
-          url = "https://dl.google.com/android/repository/sources-14_r01.zip";
+          url = !https://dl.google.com/android/repository/sources-14_r01.zip";
           sha1 = "eaf4ed7dcac46e68516a1b4aa5b0d9e5a39a7555";
         };
       
@@ -2290,7 +2396,7 @@
     archives = {
       
         all = fetchurl {
-          url = "https://dl.google.com/android/repository/sources-15_r02.zip";
+          url = !https://dl.google.com/android/repository/sources-15_r02.zip";
           sha1 = "e5992a5747c9590783fbbdd700337bf0c9f6b1fa";
         };
       
@@ -2306,7 +2412,7 @@
     archives = {
       
         all = fetchurl {
-          url = "https://dl.google.com/android/repository/sources-16_r02.zip";
+          url = !https://dl.google.com/android/repository/sources-16_r02.zip";
           sha1 = "0f83c14ed333c45d962279ab5d6bc98a0269ef84";
         };
       
@@ -2322,7 +2428,7 @@
     archives = {
       
         all = fetchurl {
-          url = "https://dl.google.com/android/repository/sources-17_r01.zip";
+          url = !https://dl.google.com/android/repository/sources-17_r01.zip";
           sha1 = "6f1f18cd2d2b1852d7f6892df9cee3823349d43a";
         };
       
@@ -2338,7 +2444,7 @@
     archives = {
       
         all = fetchurl {
-          url = "https://dl.google.com/android/repository/sources-18_r01.zip";
+          url = !https://dl.google.com/android/repository/sources-18_r01.zip";
           sha1 = "8b49fdf7433f4881a2bfb559b5dd05d8ec65fb78";
         };
       
@@ -2354,7 +2460,7 @@
     archives = {
       
         all = fetchurl {
-          url = "https://dl.google.com/android/repository/sources-19_r02.zip";
+          url = !https://dl.google.com/android/repository/sources-19_r02.zip";
           sha1 = "433a1d043ef77561571250e94cb7a0ef24a202e7";
         };
       
@@ -2370,7 +2476,7 @@
     archives = {
       
         all = fetchurl {
-          url = "https://dl.google.com/android/repository/sources-20_r01.zip";
+          url = !https://dl.google.com/android/repository/sources-20_r01.zip";
           sha1 = "8da3e40f2625f9f7ef38b7e403f49f67226c0d76";
         };
       
@@ -2386,7 +2492,7 @@
     archives = {
       
         all = fetchurl {
-          url = "https://dl.google.com/android/repository/sources-21_r01.zip";
+          url = !https://dl.google.com/android/repository/sources-21_r01.zip";
           sha1 = "137a5044915d32bea297a8c1552684802bbc2e25";
         };
       
@@ -2402,7 +2508,7 @@
     archives = {
       
         all = fetchurl {
-          url = "https://dl.google.com/android/repository/sources-22_r01.zip";
+          url = !https://dl.google.com/android/repository/sources-22_r01.zip";
           sha1 = "98320e13976d11597a4a730a8d203ac9a03ed5a6";
         };
       
@@ -2418,7 +2524,7 @@
     archives = {
       
         all = fetchurl {
-          url = "https://dl.google.com/android/repository/sources-23_r01.zip";
+          url = !https://dl.google.com/android/repository/sources-23_r01.zip";
           sha1 = "b0f15da2762b42f543c5e364c2b15b198cc99cc2";
         };
       
@@ -2434,7 +2540,7 @@
     archives = {
       
         all = fetchurl {
-          url = "https://dl.google.com/android/repository/sources-24_r01.zip";
+          url = !https://dl.google.com/android/repository/sources-24_r01.zip";
           sha1 = "6b96115830a83d654479f32ce4b724ca9011148b";
         };
       
@@ -2450,7 +2556,7 @@
     archives = {
       
         all = fetchurl {
-          url = "https://dl.google.com/android/repository/sources-25_r01.zip";
+          url = !https://dl.google.com/android/repository/sources-25_r01.zip";
           sha1 = "bbc72efd1a9bad87cc507e308f0d29aad438c52c";
         };
       
@@ -2466,7 +2572,7 @@
     archives = {
       
         all = fetchurl {
-          url = "https://dl.google.com/android/repository/sources-26_r01.zip";
+          url = !https://dl.google.com/android/repository/sources-26_r01.zip";
           sha1 = "2af701ee3223d580409288540b1d06932fd8f9b9";
         };
       
@@ -2482,7 +2588,7 @@
     archives = {
       
         all = fetchurl {
-          url = "https://dl.google.com/android/repository/sources-27_r01.zip";
+          url = !https://dl.google.com/android/repository/sources-27_r01.zip";
           sha1 = "7b714670561d08f54751af42aca929867b806596";
         };
       
@@ -2498,7 +2604,7 @@
     archives = {
       
         all = fetchurl {
-          url = "https://dl.google.com/android/repository/sources-28_r01.zip";
+          url = !https://dl.google.com/android/repository/sources-28_r01.zip";
           sha1 = "5610e0c24235ee3fa343c899ddd551be30315255";
         };
       
@@ -2514,32 +2620,13 @@
     archives = {
       
         all = fetchurl {
-          url = "https://dl.google.com/android/repository/sources-29_r01.zip";
+          url = !https://dl.google.com/android/repository/sources-29_r01.zip";
           sha1 = "d0ad249e152b3a8fe3cb7c4a329453a048be29e4";
         };
       
     };
   };
   
-  "tools"."25.2.5" = {
-    
-    name = "tools";
-    path = "tools";
-    revision = "25.2.5";
-    displayName = "Android SDK Tools 25.2.5";
-    archives = {
-      linux = fetchurl {
-        url = "https://dl.google.com/android/repository/tools_r25.2.5-linux.zip";
-        sha1 = "72df3aa1988c0a9003ccdfd7a13a7b8bd0f47fc1";
-      };
-      macosx = fetchurl {
-        url = "https://dl.google.com/android/repository/tools_r25.2.5-macosx.zip";
-        sha1 = "d2168d963ac5b616e3d3ddaf21511d084baf3659";
-      };
-      
-    };
-  };
-  
   "tools"."26.1.1" = {
     
     name = "tools";
@@ -2560,4 +2647,4 @@
   };
   
 }
-  
+  
\ No newline at end of file
diff --git a/pkgs/development/mobile/androidenv/generated/system-images-android-tv.nix b/pkgs/development/mobile/androidenv/generated/system-images-android-tv.nix
index 22da6ee9800c..69ca989b2ccf 100644
--- a/pkgs/development/mobile/androidenv/generated/system-images-android-tv.nix
+++ b/pkgs/development/mobile/androidenv/generated/system-images-android-tv.nix
@@ -57,8 +57,8 @@
     revision = "24-android-tv-x86";
     displayName = "Android TV Intel x86 Atom System Image";
     archives.all = fetchurl {
-      url = "https://dl.google.com/android/repository/sys-img/android-tv/x86-24_r20.zip";
-      sha1 = "0b8cd98dec9ebd04376ce4f6e270193ceae8acea";
+      url = "https://dl.google.com/android/repository/sys-img/android-tv/x86-24_r21.zip";
+      sha1 = "8df8e29723859a5b89febba02eaa33c39d69f261";
     };
   };
   "25".android-tv."x86" = {
@@ -67,8 +67,8 @@
     revision = "25-android-tv-x86";
     displayName = "Android TV Intel x86 Atom System Image";
     archives.all = fetchurl {
-      url = "https://dl.google.com/android/repository/sys-img/android-tv/x86-25_r14.zip";
-      sha1 = "1c88f11683375c059803c3a7be8e880cc23a6f9a";
+      url = "https://dl.google.com/android/repository/sys-img/android-tv/x86-25_r15.zip";
+      sha1 = "a6356bece5c50fc9c96d760718f4b44af324996f";
     };
   };
   "26".android-tv."x86" = {
@@ -77,8 +77,8 @@
     revision = "26-android-tv-x86";
     displayName = "Android TV Intel x86 Atom System Image";
     archives.all = fetchurl {
-      url = "https://dl.google.com/android/repository/sys-img/android-tv/x86-26_r12.zip";
-      sha1 = "d8b12e543925a0454403d2a854996a76410ec374";
+      url = "https://dl.google.com/android/repository/sys-img/android-tv/x86-26_r13.zip";
+      sha1 = "54eb031b6caf3f66c9674a8717d0aee57db5915a";
     };
   };
   "27".android-tv."x86" = {
@@ -87,8 +87,8 @@
     revision = "27-android-tv-x86";
     displayName = "Android TV Intel x86 Atom System Image";
     archives.all = fetchurl {
-      url = "https://dl.google.com/android/repository/sys-img/android-tv/x86-27_r07.zip";
-      sha1 = "5ed40e568c0d8d023c5b6c76634b22a477ed54aa";
+      url = "https://dl.google.com/android/repository/sys-img/android-tv/x86-27_r08.zip";
+      sha1 = "76af9dca128f38ab38f8adedd60a278920900f74";
     };
   };
   "28".android-tv."x86" = {
@@ -97,8 +97,8 @@
     revision = "28-android-tv-x86";
     displayName = "Android TV Intel x86 Atom System Image";
     archives.all = fetchurl {
-      url = "https://dl.google.com/android/repository/sys-img/android-tv/x86-28_r08.zip";
-      sha1 = "f5f8f296dfaca7945434992761c8d47d50257c21";
+      url = "https://dl.google.com/android/repository/sys-img/android-tv/x86-28_r09.zip";
+      sha1 = "7fbf783dedfab2c6dc6aada756854b19625bee66";
     };
   };
   "Q".android-tv."x86" = {
@@ -111,4 +111,4 @@
       sha1 = "80c66ddce0dbe53fe6fedcade230d518112fffb1";
     };
   };
-}
+}
\ No newline at end of file
diff --git a/pkgs/development/mobile/androidenv/generated/system-images-android-wear-cn.nix b/pkgs/development/mobile/androidenv/generated/system-images-android-wear-cn.nix
index 36ff0b01cd6d..9d8ce97b5e7d 100644
--- a/pkgs/development/mobile/androidenv/generated/system-images-android-wear-cn.nix
+++ b/pkgs/development/mobile/androidenv/generated/system-images-android-wear-cn.nix
@@ -41,4 +41,4 @@
       sha1 = "2099d87709c5e064273925dbf2cf1fd081bf0262";
     };
   };
-}
+}
\ No newline at end of file
diff --git a/pkgs/development/mobile/androidenv/generated/system-images-android-wear.nix b/pkgs/development/mobile/androidenv/generated/system-images-android-wear.nix
index e672c75031ff..b9cea64a7e72 100644
--- a/pkgs/development/mobile/androidenv/generated/system-images-android-wear.nix
+++ b/pkgs/development/mobile/androidenv/generated/system-images-android-wear.nix
@@ -61,4 +61,4 @@
       sha1 = "b80bd53ab69f19441714bff2e4d55931e6d3f7be";
     };
   };
-}
+}
\ No newline at end of file
diff --git a/pkgs/development/mobile/androidenv/generated/system-images-android.nix b/pkgs/development/mobile/androidenv/generated/system-images-android.nix
index f5863cb0d4e8..3f79e8aee54c 100644
--- a/pkgs/development/mobile/androidenv/generated/system-images-android.nix
+++ b/pkgs/development/mobile/androidenv/generated/system-images-android.nix
@@ -281,6 +281,28 @@
       sha1 = "ce03c42d80c0fc6dc47f6455dbee7aa275d02780";
     };
   };
+  "29".default."x86" = {
+    name = "system-image-29-default-x86";
+    path = "system-images/android-29/default/x86";
+    revision = "29-default-x86";
+    displayName = "Intel x86 Atom System Image";
+    archives.all = fetchurl {
+      url = "https://dl.google.com/android/repository/sys-img/android/x86-29_r07-windows.zip";
+      sha1 = "e0e6504734f601c28350528d39a4b17b3e0f82dc";
+    };
+  };
+  "29".default."x86" = {
+    name = "system-image-29-default-x86";
+    path = "system-images/android-29/default/x86";
+    revision = "29-default-x86";
+    displayName = "Intel x86 Atom System Image";
+    archives.all = fetchurl {
+      url = "https://dl.google.com/android/repository/sys-img/android/x86-29_r07-darwin.zip";
+      sha1 = "e0e6504734f601c28350528d39a4b17b3e0f82dc";
+      url = "https://dl.google.com/android/repository/sys-img/android/x86-29_r07-linux.zip";
+      sha1 = "e0e6504734f601c28350528d39a4b17b3e0f82dc";
+    };
+  };
   "21".default."x86_64" = {
     name = "system-image-21-default-x86_64";
     path = "system-images/android-21/default/x86_64";
@@ -361,4 +383,26 @@
       sha1 = "d47a85c8f4e9fd57df97814ad8884eeb0f3a0ef0";
     };
   };
-}
+  "29".default."x86_64" = {
+    name = "system-image-29-default-x86_64";
+    path = "system-images/android-29/default/x86_64";
+    revision = "29-default-x86_64";
+    displayName = "Intel x86 Atom_64 System Image";
+    archives.all = fetchurl {
+      url = "https://dl.google.com/android/repository/sys-img/android/x86_64-29_r07-windows.zip";
+      sha1 = "c8e307b885a68f71b4889a70bffea729fc4ecbfa";
+    };
+  };
+  "29".default."x86_64" = {
+    name = "system-image-29-default-x86_64";
+    path = "system-images/android-29/default/x86_64";
+    revision = "29-default-x86_64";
+    displayName = "Intel x86 Atom_64 System Image";
+    archives.all = fetchurl {
+      url = "https://dl.google.com/android/repository/sys-img/android/x86_64-29_r07-darwin.zip";
+      sha1 = "c8e307b885a68f71b4889a70bffea729fc4ecbfa";
+      url = "https://dl.google.com/android/repository/sys-img/android/x86_64-29_r07-linux.zip";
+      sha1 = "c8e307b885a68f71b4889a70bffea729fc4ecbfa";
+    };
+  };
+}
\ No newline at end of file
diff --git a/pkgs/development/mobile/androidenv/generated/system-images-google_apis.nix b/pkgs/development/mobile/androidenv/generated/system-images-google_apis.nix
index a67ce9cfea40..8de19a1c248d 100644
--- a/pkgs/development/mobile/androidenv/generated/system-images-google_apis.nix
+++ b/pkgs/development/mobile/androidenv/generated/system-images-google_apis.nix
@@ -107,8 +107,8 @@
     revision = "19-google_apis-x86";
     displayName = "Google APIs Intel x86 Atom System Image";
     archives.all = fetchurl {
-      url = "https://dl.google.com/android/repository/sys-img/google_apis/x86-19_r38.zip";
-      sha1 = "928e4ec82876c61ef53451425d10ccb840cdd0f2";
+      url = "https://dl.google.com/android/repository/sys-img/google_apis/x86-19_r39.zip";
+      sha1 = "c9c9550c19eb5913b8e36260283f9f1483bee084";
     };
   };
   "19".google_apis."armeabi-v7a" = {
@@ -117,8 +117,8 @@
     revision = "19-google_apis-armeabi-v7a";
     displayName = "Google APIs ARM EABI v7a System Image";
     archives.all = fetchurl {
-      url = "https://dl.google.com/android/repository/sys-img/google_apis/armeabi-v7a-19_r38.zip";
-      sha1 = "434edd2ddc39d1ca083a5fa9721c0db8ab804737";
+      url = "https://dl.google.com/android/repository/sys-img/google_apis/armeabi-v7a-19_r39.zip";
+      sha1 = "e40083d1239c0a67eef1e69779a553fd34fcdf8a";
     };
   };
   "21".google_apis."x86" = {
@@ -127,8 +127,8 @@
     revision = "21-google_apis-x86";
     displayName = "Google APIs Intel x86 Atom System Image";
     archives.all = fetchurl {
-      url = "https://dl.google.com/android/repository/sys-img/google_apis/x86-21_r30.zip";
-      sha1 = "37548caae9e2897fb1d2b15f7fcf624c714cb610";
+      url = "https://dl.google.com/android/repository/sys-img/google_apis/x86-21_r31.zip";
+      sha1 = "25cb9642131ebbc25c2f5f9bd880b37bcf47798e";
     };
   };
   "21".google_apis."x86_64" = {
@@ -137,8 +137,8 @@
     revision = "21-google_apis-x86_64";
     displayName = "Google APIs Intel x86 Atom_64 System Image";
     archives.all = fetchurl {
-      url = "https://dl.google.com/android/repository/sys-img/google_apis/x86_64-21_r30.zip";
-      sha1 = "82d34fdaae2916bd4d48a4f144db51e4e5719aa4";
+      url = "https://dl.google.com/android/repository/sys-img/google_apis/x86_64-21_r31.zip";
+      sha1 = "2622f6449f4f4bf9a85c71b757971111a794574e";
     };
   };
   "21".google_apis."armeabi-v7a" = {
@@ -147,8 +147,8 @@
     revision = "21-google_apis-armeabi-v7a";
     displayName = "Google APIs ARM EABI v7a System Image";
     archives.all = fetchurl {
-      url = "https://dl.google.com/android/repository/sys-img/google_apis/armeabi-v7a-21_r30.zip";
-      sha1 = "bbdbbb3c4387752a8f28718a3190d901c0378058";
+      url = "https://dl.google.com/android/repository/sys-img/google_apis/armeabi-v7a-21_r31.zip";
+      sha1 = "14291f4ff2d55bbee3d038174a33782a672c7c44";
     };
   };
   "22".google_apis."x86" = {
@@ -157,8 +157,8 @@
     revision = "22-google_apis-x86";
     displayName = "Google APIs Intel x86 Atom System Image";
     archives.all = fetchurl {
-      url = "https://dl.google.com/android/repository/sys-img/google_apis/x86-22_r24.zip";
-      sha1 = "e4cd95b1c0837fc12d6544742e82d8ef344c8758";
+      url = "https://dl.google.com/android/repository/sys-img/google_apis/x86-22_r25.zip";
+      sha1 = "b1dccbf827fd13e7353bfce2b3516644fe6f3542";
     };
   };
   "22".google_apis."armeabi-v7a" = {
@@ -177,8 +177,8 @@
     revision = "22-google_apis-x86_64";
     displayName = "Google APIs Intel x86 Atom_64 System Image";
     archives.all = fetchurl {
-      url = "https://dl.google.com/android/repository/sys-img/google_apis/x86_64-22_r24.zip";
-      sha1 = "cde738f9353606af69ad7b4e625c957a4d603f27";
+      url = "https://dl.google.com/android/repository/sys-img/google_apis/x86_64-22_r25.zip";
+      sha1 = "bc9482c5971357ab28e0fefcc3c3c4c847026b69";
     };
   };
   "23".google_apis."x86" = {
@@ -187,8 +187,8 @@
     revision = "23-google_apis-x86";
     displayName = "Google APIs Intel x86 Atom System Image";
     archives.all = fetchurl {
-      url = "https://dl.google.com/android/repository/sys-img/google_apis/x86-23_r31.zip";
-      sha1 = "877cf79f5198fa53351eab08ba9ce162dc84f7ba";
+      url = "https://dl.google.com/android/repository/sys-img/google_apis/x86-23_r32.zip";
+      sha1 = "17cb2d3b1ad5163b2bed183066ec1a73bc33d07e";
     };
   };
   "23".google_apis."x86_64" = {
@@ -197,8 +197,8 @@
     revision = "23-google_apis-x86_64";
     displayName = "Google APIs Intel x86 Atom_64 System Image";
     archives.all = fetchurl {
-      url = "https://dl.google.com/android/repository/sys-img/google_apis/x86_64-23_r31.zip";
-      sha1 = "342c39df061804ee0d5bc671147e90dead3d6665";
+      url = "https://dl.google.com/android/repository/sys-img/google_apis/x86_64-23_r32.zip";
+      sha1 = "835f1f2c392f8ebcf29cf4284bfe21a3bf57b83e";
     };
   };
   "23".google_apis."armeabi-v7a" = {
@@ -207,8 +207,8 @@
     revision = "23-google_apis-armeabi-v7a";
     displayName = "Google APIs ARM EABI v7a System Image";
     archives.all = fetchurl {
-      url = "https://dl.google.com/android/repository/sys-img/google_apis/armeabi-v7a-23_r31.zip";
-      sha1 = "da0a07800b4eec53fcdb2e5c3b69a9a5d7a6b8a6";
+      url = "https://dl.google.com/android/repository/sys-img/google_apis/armeabi-v7a-23_r32.zip";
+      sha1 = "b7c5ac822df28ca50f7add90acc1c343a8c70325";
     };
   };
   "24".google_apis."x86" = {
@@ -217,8 +217,8 @@
     revision = "24-google_apis-x86";
     displayName = "Google APIs Intel x86 Atom System Image";
     archives.all = fetchurl {
-      url = "https://dl.google.com/android/repository/sys-img/google_apis/x86-24_r25.zip";
-      sha1 = "53dba25eed8359aba394a1be1c7ccb741a459ec0";
+      url = "https://dl.google.com/android/repository/sys-img/google_apis/x86-24_r26.zip";
+      sha1 = "ab5ebe67b94b13edfc5a6bad983ccfd14147f257";
     };
   };
   "24".google_apis."x86_64" = {
@@ -227,18 +227,18 @@
     revision = "24-google_apis-x86_64";
     displayName = "Google APIs Intel x86 Atom_64 System Image";
     archives.all = fetchurl {
-      url = "https://dl.google.com/android/repository/sys-img/google_apis/x86_64-24_r25.zip";
-      sha1 = "d757dd13ad9b0ba4dd872660e31b6506f60dcf32";
+      url = "https://dl.google.com/android/repository/sys-img/google_apis/x86_64-24_r26.zip";
+      sha1 = "eb156e740cfd2c835657a0afee09685d7f4cf083";
     };
   };
-  "24".google_apis."armeabi-v7a" = {
-    name = "system-image-24-google_apis-armeabi-v7a";
-    path = "system-images/android-24/google_apis/armeabi-v7a";
-    revision = "24-google_apis-armeabi-v7a";
-    displayName = "Google APIs ARM EABI v7a System Image";
+  "24".default."armeabi-v7a" = {
+    name = "system-image-24-default-armeabi-v7a";
+    path = "system-images/android-24/default/armeabi-v7a";
+    revision = "24-default-armeabi-v7a";
+    displayName = "ARM EABI v7a System Image";
     archives.all = fetchurl {
-      url = "https://dl.google.com/android/repository/sys-img/google_apis/armeabi-v7a-24_r25.zip";
-      sha1 = "9a0ec5e9a239a7a6889364e44e9fa4fcd0052c6b";
+      url = "https://dl.google.com/android/repository/sys-img/google_apis/armeabi-v7a-24_r07.zip";
+      sha1 = "cfe537f22f994c317c40aaa59b00391628c3fa4b";
     };
   };
   "24".google_apis."arm64-v8a" = {
@@ -247,8 +247,8 @@
     revision = "24-google_apis-arm64-v8a";
     displayName = "Google APIs ARM 64 v8a System Image";
     archives.all = fetchurl {
-      url = "https://dl.google.com/android/repository/sys-img/google_apis/arm64-v8a-24_r25.zip";
-      sha1 = "5ff407d439e3c595ce9221f445a31dcc35df5a86";
+      url = "https://dl.google.com/android/repository/sys-img/google_apis/arm64-v8a-24_r26.zip";
+      sha1 = "47375deb9bb83bf8e45d5dc75c8336393fcd14eb";
     };
   };
   "25".google_apis."x86" = {
@@ -257,8 +257,8 @@
     revision = "25-google_apis-x86";
     displayName = "Google APIs Intel x86 Atom System Image";
     archives.all = fetchurl {
-      url = "https://dl.google.com/android/repository/sys-img/google_apis/x86-25_r16.zip";
-      sha1 = "562e3335c6334b8d1947bb9efb90f8d82f2d3e4d";
+      url = "https://dl.google.com/android/repository/sys-img/google_apis/x86-25_r17.zip";
+      sha1 = "81c2a65330f5d0301b65fbd9ffab8d67e4c1b006";
     };
   };
   "25".google_apis."x86_64" = {
@@ -267,8 +267,8 @@
     revision = "25-google_apis-x86_64";
     displayName = "Google APIs Intel x86 Atom_64 System Image";
     archives.all = fetchurl {
-      url = "https://dl.google.com/android/repository/sys-img/google_apis/x86_64-25_r16.zip";
-      sha1 = "e08b94903631d58964467b0b310c93642d85df6c";
+      url = "https://dl.google.com/android/repository/sys-img/google_apis/x86_64-25_r17.zip";
+      sha1 = "0280257720473aa6d944c1d668db33d852e13f38";
     };
   };
   "25".google_apis."armeabi-v7a" = {
@@ -277,8 +277,8 @@
     revision = "25-google_apis-armeabi-v7a";
     displayName = "Google APIs ARM EABI v7a System Image";
     archives.all = fetchurl {
-      url = "https://dl.google.com/android/repository/sys-img/google_apis/armeabi-v7a-25_r16.zip";
-      sha1 = "4c49e0edb845b0bf1f231cb0e8598b1a9f9aa9c8";
+      url = "https://dl.google.com/android/repository/sys-img/google_apis/armeabi-v7a-25_r17.zip";
+      sha1 = "4ff641c6f6ef4fd6bda9e678c7f27364c650e012";
     };
   };
   "25".google_apis."arm64-v8a" = {
@@ -287,8 +287,8 @@
     revision = "25-google_apis-arm64-v8a";
     displayName = "Google APIs ARM 64 v8a System Image";
     archives.all = fetchurl {
-      url = "https://dl.google.com/android/repository/sys-img/google_apis/arm64-v8a-25_r16.zip";
-      sha1 = "33ffbd335d9a6dc8d9843469d0963091566b3167";
+      url = "https://dl.google.com/android/repository/sys-img/google_apis/arm64-v8a-25_r17.zip";
+      sha1 = "f3b962e3556ff526231b058a43556be36a4c0458";
     };
   };
   "26".google_apis."x86" = {
@@ -297,8 +297,8 @@
     revision = "26-google_apis-x86";
     displayName = "Google APIs Intel x86 Atom System Image";
     archives.all = fetchurl {
-      url = "https://dl.google.com/android/repository/sys-img/google_apis/x86-26_r14.zip";
-      sha1 = "935da6794d5f64f7ae20a1f352929cb7e3b20cba";
+      url = "https://dl.google.com/android/repository/sys-img/google_apis/x86-26_r15.zip";
+      sha1 = "4dbe0f792d426a73bf9d16e8d8cbb1b70714bb11";
     };
   };
   "26".google_apis."x86_64" = {
@@ -307,8 +307,8 @@
     revision = "26-google_apis-x86_64";
     displayName = "Google APIs Intel x86 Atom_64 System Image";
     archives.all = fetchurl {
-      url = "https://dl.google.com/android/repository/sys-img/google_apis/x86_64-26_r14.zip";
-      sha1 = "965631f0554ca9027ac465ba147baa6a6a22fcce";
+      url = "https://dl.google.com/android/repository/sys-img/google_apis/x86_64-26_r15.zip";
+      sha1 = "daaf505460254b523492e488aa408be335fb9b3e";
     };
   };
   "27".google_apis."x86" = {
@@ -317,18 +317,18 @@
     revision = "27-google_apis-x86";
     displayName = "Google APIs Intel x86 Atom System Image";
     archives.all = fetchurl {
-      url = "https://dl.google.com/android/repository/sys-img/google_apis/x86-27_r09.zip";
-      sha1 = "ab009fc1308ded01539af4f8233b252d411145bc";
+      url = "https://dl.google.com/android/repository/sys-img/google_apis/x86-27_r10.zip";
+      sha1 = "162d448d28f47f825051cc689dbc75e8b0734668";
     };
   };
-  "28".google_apis."x86" = {
-    name = "system-image-28-google_apis-x86";
-    path = "system-images/android-28/google_apis/x86";
-    revision = "28-google_apis-x86";
-    displayName = "Google APIs Intel x86 Atom System Image";
+  "28".google_ndk."x86" = {
+    name = "system-image-28-google_ndk-x86";
+    path = "system-images/android-28/google_ndk/x86";
+    revision = "28-google_ndk-x86";
+    displayName = "Google X86_ARM Intel x86 Atom System Image";
     archives.all = fetchurl {
-      url = "https://dl.google.com/android/repository/sys-img/google_apis/x86-28_r09.zip";
-      sha1 = "7c84ba5cbc009132ce38df52830c17b9bffc54bb";
+      url = "https://dl.google.com/android/repository/sys-img/google_apis/x86-28_r10.zip";
+      sha1 = "7163ab962239af70bbe97c3dcaa5e64ede202149";
     };
   };
   "28".google_apis."x86_64" = {
@@ -337,8 +337,8 @@
     revision = "28-google_apis-x86_64";
     displayName = "Google APIs Intel x86 Atom_64 System Image";
     archives.all = fetchurl {
-      url = "https://dl.google.com/android/repository/sys-img/google_apis/x86_64-28_r09.zip";
-      sha1 = "eeb066346d29194e5b9387a0c0dd0f9e2a570b70";
+      url = "https://dl.google.com/android/repository/sys-img/google_apis/x86_64-28_r10.zip";
+      sha1 = "d2ad593541e74c50abae7075e8b5197985f27392";
     };
   };
   "29".google_apis."x86" = {
@@ -347,8 +347,8 @@
     revision = "29-google_apis-x86";
     displayName = "Google APIs Intel x86 Atom System Image";
     archives.all = fetchurl {
-      url = "https://dl.google.com/android/repository/sys-img/google_apis/x86-29_r09.zip";
-      sha1 = "33d71d17138ea322dec2dea6d8198aebf4767ab3";
+      url = "https://dl.google.com/android/repository/sys-img/google_apis/x86-29_r10.zip";
+      sha1 = "914e15341143c52d79828d3050e75590b8da70b8";
     };
   };
   "29".google_apis."x86_64" = {
@@ -357,28 +357,28 @@
     revision = "29-google_apis-x86_64";
     displayName = "Google APIs Intel x86 Atom_64 System Image";
     archives.all = fetchurl {
-      url = "https://dl.google.com/android/repository/sys-img/google_apis/x86_64-29_r09.zip";
-      sha1 = "0aa76b20a7ad30f2e41bc21b897b848d82533d26";
+      url = "https://dl.google.com/android/repository/sys-img/google_apis/x86_64-29_r10.zip";
+      sha1 = "0f9d76cddfe18d3621f94ceae3553600417f9d88";
     };
   };
-  "R".google_apis."x86" = {
-    name = "system-image-R-google_apis-x86";
-    path = "system-images/android-R/google_apis/x86";
-    revision = "R-google_apis-x86";
+  "30".google_apis."x86" = {
+    name = "system-image-30-google_apis-x86";
+    path = "system-images/android-30/google_apis/x86";
+    revision = "30-google_apis-x86";
     displayName = "Google APIs Intel x86 Atom System Image";
     archives.all = fetchurl {
-      url = "https://dl.google.com/android/repository/sys-img/google_apis/x86-R_r01.zip";
-      sha1 = "4e260bef94760eecba3224b68c1a4fed0fb89485";
+      url = "https://dl.google.com/android/repository/sys-img/google_apis/x86-30_r07.zip";
+      sha1 = "ebe1b5374abccafa96ffd61eb5ee9ee7b9ba461c";
     };
   };
-  "R".google_apis."x86_64" = {
-    name = "system-image-R-google_apis-x86_64";
-    path = "system-images/android-R/google_apis/x86_64";
-    revision = "R-google_apis-x86_64";
+  "30".google_apis."x86_64" = {
+    name = "system-image-30-google_apis-x86_64";
+    path = "system-images/android-30/google_apis/x86_64";
+    revision = "30-google_apis-x86_64";
     displayName = "Google APIs Intel x86 Atom_64 System Image";
     archives.all = fetchurl {
-      url = "https://dl.google.com/android/repository/sys-img/google_apis/x86_64-R_r01.zip";
-      sha1 = "ae12e1c3e1b36043a299359850e9315f47262f81";
+      url = "https://dl.google.com/android/repository/sys-img/google_apis/x86_64-30_r07.zip";
+      sha1 = "340f869117d86d0babcfc8d83e96d72f8c1971ef";
     };
   };
-}
+}
\ No newline at end of file
diff --git a/pkgs/development/mobile/androidenv/generated/system-images-google_apis_playstore.nix b/pkgs/development/mobile/androidenv/generated/system-images-google_apis_playstore.nix
index 554f4b2df99e..86af55d398ab 100644
--- a/pkgs/development/mobile/androidenv/generated/system-images-google_apis_playstore.nix
+++ b/pkgs/development/mobile/androidenv/generated/system-images-google_apis_playstore.nix
@@ -51,6 +51,16 @@
       sha1 = "5381f9d52a3bf1967c9c92a25b20012cd68764c8";
     };
   };
+  "28".google_apis_playstore."x86" = {
+    name = "system-image-28-google_apis_playstore-x86";
+    path = "system-images/android-28/google_apis_playstore/x86";
+    revision = "28-google_apis_playstore-x86";
+    displayName = "Google Play Intel x86 Atom System Image";
+    archives.all = fetchurl {
+      url = "https://dl.google.com/android/repository/sys-img/google_apis_playstore/x86-28_r09.zip";
+      sha1 = "97d9d4f4a2afa8b0f5d52e90748e19c10406ca93";
+    };
+  };
   "28".google_apis_playstore."x86_64" = {
     name = "system-image-28-google_apis_playstore-x86_64";
     path = "system-images/android-28/google_apis_playstore/x86_64";
@@ -61,4 +71,92 @@
       sha1 = "a767da996fdea7a1f5632a9206fa5c009d6e580c";
     };
   };
-}
+  "29".google_apis_playstore."x86" = {
+    name = "system-image-29-google_apis_playstore-x86";
+    path = "system-images/android-29/google_apis_playstore/x86";
+    revision = "29-google_apis_playstore-x86";
+    displayName = "Google Play Intel x86 Atom System Image";
+    archives.all = fetchurl {
+      url = "https://dl.google.com/android/repository/sys-img/google_apis_playstore/x86-29_r08-windows.zip";
+      sha1 = "1c45e690e9ee6a44f40549e9fb68d3fd52ba4970";
+    };
+  };
+  "29".google_apis_playstore."x86" = {
+    name = "system-image-29-google_apis_playstore-x86";
+    path = "system-images/android-29/google_apis_playstore/x86";
+    revision = "29-google_apis_playstore-x86";
+    displayName = "Google Play Intel x86 Atom System Image";
+    archives.all = fetchurl {
+      url = "https://dl.google.com/android/repository/sys-img/google_apis_playstore/x86-29_r08-darwin.zip";
+      sha1 = "1c45e690e9ee6a44f40549e9fb68d3fd52ba4970";
+      url = "https://dl.google.com/android/repository/sys-img/google_apis_playstore/x86-29_r08-linux.zip";
+      sha1 = "1c45e690e9ee6a44f40549e9fb68d3fd52ba4970";
+    };
+  };
+  "29".google_apis_playstore."x86_64" = {
+    name = "system-image-29-google_apis_playstore-x86_64";
+    path = "system-images/android-29/google_apis_playstore/x86_64";
+    revision = "29-google_apis_playstore-x86_64";
+    displayName = "Google Play Intel x86 Atom_64 System Image";
+    archives.all = fetchurl {
+      url = "https://dl.google.com/android/repository/sys-img/google_apis_playstore/x86_64-29_r08-windows.zip";
+      sha1 = "94835980b4a6eaeeb41936d7fb1381698e48433a";
+    };
+  };
+  "29".google_apis_playstore."x86_64" = {
+    name = "system-image-29-google_apis_playstore-x86_64";
+    path = "system-images/android-29/google_apis_playstore/x86_64";
+    revision = "29-google_apis_playstore-x86_64";
+    displayName = "Google Play Intel x86 Atom_64 System Image";
+    archives.all = fetchurl {
+      url = "https://dl.google.com/android/repository/sys-img/google_apis_playstore/x86_64-29_r08-darwin.zip";
+      sha1 = "94835980b4a6eaeeb41936d7fb1381698e48433a";
+      url = "https://dl.google.com/android/repository/sys-img/google_apis_playstore/x86_64-29_r08-linux.zip";
+      sha1 = "94835980b4a6eaeeb41936d7fb1381698e48433a";
+    };
+  };
+  "30".google_apis_playstore."x86" = {
+    name = "system-image-30-google_apis_playstore-x86";
+    path = "system-images/android-30/google_apis_playstore/x86";
+    revision = "30-google_apis_playstore-x86";
+    displayName = "Google Play Intel x86 Atom System Image";
+    archives.all = fetchurl {
+      url = "https://dl.google.com/android/repository/sys-img/google_apis_playstore/x86-30_r07-windows.zip";
+      sha1 = "af559fc7e2de6e73eecfbc7950388c0e63bde0a5";
+    };
+  };
+  "30".google_apis_playstore."x86" = {
+    name = "system-image-30-google_apis_playstore-x86";
+    path = "system-images/android-30/google_apis_playstore/x86";
+    revision = "30-google_apis_playstore-x86";
+    displayName = "Google Play Intel x86 Atom System Image";
+    archives.all = fetchurl {
+      url = "https://dl.google.com/android/repository/sys-img/google_apis_playstore/x86-30_r07-darwin.zip";
+      sha1 = "af559fc7e2de6e73eecfbc7950388c0e63bde0a5";
+      url = "https://dl.google.com/android/repository/sys-img/google_apis_playstore/x86-30_r07-linux.zip";
+      sha1 = "af559fc7e2de6e73eecfbc7950388c0e63bde0a5";
+    };
+  };
+  "30".google_apis_playstore."x86_64" = {
+    name = "system-image-30-google_apis_playstore-x86_64";
+    path = "system-images/android-30/google_apis_playstore/x86_64";
+    revision = "30-google_apis_playstore-x86_64";
+    displayName = "Google Play Intel x86 Atom_64 System Image";
+    archives.all = fetchurl {
+      url = "https://dl.google.com/android/repository/sys-img/google_apis_playstore/x86_64-30_r07-windows.zip";
+      sha1 = "4770d27f7dc3668fa3de158dc5f1be7d26773424";
+    };
+  };
+  "30".google_apis_playstore."x86_64" = {
+    name = "system-image-30-google_apis_playstore-x86_64";
+    path = "system-images/android-30/google_apis_playstore/x86_64";
+    revision = "30-google_apis_playstore-x86_64";
+    displayName = "Google Play Intel x86 Atom_64 System Image";
+    archives.all = fetchurl {
+      url = "https://dl.google.com/android/repository/sys-img/google_apis_playstore/x86_64-30_r07-darwin.zip";
+      sha1 = "4770d27f7dc3668fa3de158dc5f1be7d26773424";
+      url = "https://dl.google.com/android/repository/sys-img/google_apis_playstore/x86_64-30_r07-linux.zip";
+      sha1 = "4770d27f7dc3668fa3de158dc5f1be7d26773424";
+    };
+  };
+}
\ No newline at end of file
