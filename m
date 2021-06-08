From: =?utf-8?q?Nguy=E1=BB=85n_Gia_Phong?= <mcsinyx@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openal-soft: 1.19.1 -> 1.21.1
Date: Tue, 08 Jun 2021 08:59:36 +0000
Message-ID: <126184.patch.9c1cb88c0572@nixpkgs.nixlore.dev>
In-Reply-To: <126184@nixpkgs.nixlore.dev>
References: <126184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126184/commits/9c1cb88c05722cd63d511a7397a3d75db6a4f556
X-GitHub-Login: McSinyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/openal-soft/default.nix         | 12 +++++------
 .../libraries/openal-soft/search-out.patch    | 21 ++++++++++---------
 2 files changed, 17 insertions(+), 16 deletions(-)

diff --git a/pkgs/development/libraries/openal-soft/default.nix b/pkgs/development/libraries/openal-soft/default.nix
index 43c781cf52ce..e1b65c667032 100644
--- a/pkgs/development/libraries/openal-soft/default.nix
+++ b/pkgs/development/libraries/openal-soft/default.nix
@@ -10,21 +10,21 @@ assert alsaSupport -> alsaLib != null;
 assert pulseSupport -> libpulseaudio != null;
 
 stdenv.mkDerivation rec {
-  version = "1.19.1";
+  version = "1.21.1";
   pname = "openal-soft";
 
   src = fetchFromGitHub {
     owner = "kcat";
     repo = "openal-soft";
-    rev = "${pname}-${version}";
-    sha256 = "0b0g0q1c36nfb289xcaaj3cmyfpiswvvgky3qyalsf9n4dj7vnzi";
+    rev = "${version}";
+    sha256 = "025qlh2sm4l75hljhcw740i0fh84pdmz97hz16nbwrfs6n93l1xf";
   };
 
   # this will make it find its own data files (e.g. HRTF profiles)
   # without any other configuration
   patches = [ ./search-out.patch ];
   postPatch = ''
-    substituteInPlace Alc/helpers.c \
+    substituteInPlace alc/helpers.cpp \
       --replace "@OUT@" $out
   '';
 
@@ -40,8 +40,8 @@ stdenv.mkDerivation rec {
     ++ optional pulseSupport "-lpulse");
 
   meta = {
-    description = "OpenAL alternative";
-    homepage = "https://kcat.strangesoft.net/openal.html";
+    description = "Software implementation of OpenAL";
+    homepage = "https://kcat.tomasu.net/openal.html";
     license = licenses.lgpl2;
     maintainers = with maintainers; [ftrvxmtrx];
     platforms = platforms.unix;
diff --git a/pkgs/development/libraries/openal-soft/search-out.patch b/pkgs/development/libraries/openal-soft/search-out.patch
index 0f9c2abad3c3..1ce307f5f98d 100644
--- a/pkgs/development/libraries/openal-soft/search-out.patch
+++ b/pkgs/development/libraries/openal-soft/search-out.patch
@@ -1,12 +1,13 @@
-diff -Nuar a/Alc/helpers.c b/Alc/helpers.c
---- a/Alc/helpers.c	1970-01-01 00:00:01.000000000 +0000
-+++ b/Alc/helpers.c	1970-01-01 00:00:02.000000000 +0000
-@@ -951,6 +951,8 @@
-             }
-         }
- 
-+        DirectorySearch("@OUT@/share", ext, &results);
-+
-         alstr_reset(&path);
+diff --git a/alc/helpers.cpp b/alc/helpers.cpp
+index 8c1c8562..59947ba2 100644
+--- a/alc/helpers.cpp
++++ b/alc/helpers.cpp
+@@ -384,7 +384,7 @@ al::vector<std::string> SearchDataFiles(const char *ext, const char *subdir)
      }
  
+     // Search global data dirs
+-    std::string datadirs{al::getenv("XDG_DATA_DIRS").value_or("/usr/local/share/:/usr/share/")};
++    std::string datadirs{al::getenv("XDG_DATA_DIRS").value_or("@OUT@/share/:/usr/local/share/:/usr/share/")};
+ 
+     size_t curpos{0u};
+     while(curpos < datadirs.size())
