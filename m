From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] powermanga: store high scores in the config directory
Date: Sat, 05 Dec 2026 12:19:04 +0000
Message-ID: <597910.patch.0f8fdcf7a078@nixpkgs.nixlore.dev>
In-Reply-To: <597910@nixpkgs.nixlore.dev>
References: <597910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597910/commits/0f8fdcf7a0786f927938f782e28dfcd1025fc33c
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/po/powermanga/package.nix        |  5 +-
 .../po/powermanga/scores-in-config-dir.patch  | 79 +++++++++++++++++++
 2 files changed, 83 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/by-name/po/powermanga/scores-in-config-dir.patch

diff --git a/pkgs/by-name/po/powermanga/package.nix b/pkgs/by-name/po/powermanga/package.nix
index 47e211d267c1..8bed1101b0d7 100644
--- a/pkgs/by-name/po/powermanga/package.nix
+++ b/pkgs/by-name/po/powermanga/package.nix
@@ -19,7 +19,10 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-MKm+vzoZHS8Iu2bFxBHFUtRlFlXJJQli4gFI3ugpJh0=";
   };
 
-  patches = [ ./config-dir-size.patch ];
+  patches = [
+    ./config-dir-size.patch
+    ./scores-in-config-dir.patch
+  ];
 
   # upstream's FindSDL2 splits "-framework Cocoa", so CMake links -lCocoa
   postPatch = lib.optionalString stdenv.hostPlatform.isDarwin ''
diff --git a/pkgs/by-name/po/powermanga/scores-in-config-dir.patch b/pkgs/by-name/po/powermanga/scores-in-config-dir.patch
new file mode 100644
index 000000000000..0f65ed0e42de
--- /dev/null
+++ b/pkgs/by-name/po/powermanga/scores-in-config-dir.patch
@@ -0,0 +1,79 @@
+Keep the high scores in the config directory, ~/.config/tlk-games, instead
+of the current directory (CMake builds) or /var/games (autotools builds).
+
+diff --git a/src/config_file.c b/src/config_file.c
+index 97b9197..84edfb0 100644
+--- a/src/config_file.c
++++ b/src/config_file.c
+@@ -625,3 +625,17 @@ configfile_get_lang (void)
+ {
+   return lang_to_text[power_conf->lang];
+ }
++
++/**
++ * Return the configuration directory, creating it if needed
++ * @return Pathname of the directory, or "." if it can't be created
++ */
++const char *
++configfile_get_dir (void)
++{
++  if (config_dir == NULL && !configfile_check_dir ())
++    {
++      return ".";
++    }
++  return config_dir;
++}
+diff --git a/src/config_file.h b/src/config_file.h
+index c7765f9..baaf837 100644
+--- a/src/config_file.h
++++ b/src/config_file.h
+@@ -74,6 +74,7 @@ extern "C"
+   void configfile_free (void);
+   bool configfile_scan_arguments (Sint32 arg_count, char **arg_values);
+   const char *configfile_get_lang (void);
++  const char *configfile_get_dir (void);
+ 
+ #ifdef __cplusplus
+ }
+diff --git a/src/menu_sections.c b/src/menu_sections.c
+index 2bf83ac..fee0097 100644
+--- a/src/menu_sections.c
++++ b/src/menu_sections.c
+@@ -40,6 +40,19 @@
+ /** Names of the score filenames follow the difficulty level */
+ static const char *score_filenames[] =
+   { SCOREFILE "-easy", SCOREFILE, SCOREFILE "-hard" };
++/**
++ * Return the high scores file of the current difficulty, in the
++ * configuration directory
++ */
++static const char *
++high_scores_pathname (void)
++{
++  static char pathname[512];
++  snprintf (pathname, sizeof (pathname), "%s/%s", configfile_get_dir (),
++            score_filenames[power_conf->difficulty]);
++  return pathname;
++}
++
+ /** Code of the current menu section */
+ Uint32 menu_section = NO_SECTION_SELECTED;
+ 
+@@ -768,7 +781,7 @@ high_scores_load_file (void)
+   size_t fsize;
+   FILE *fstream;
+   char *filedata;
+-  const char *filename = score_filenames[power_conf->difficulty];
++  const char *filename = high_scores_pathname ();
+ #if defined(_WIN32_WCE)
+   char *pathname = locate_data_file (filename);
+   if (pathname == NULL)
+@@ -915,7 +928,7 @@ high_score_save (void)
+ #if defined(_WIN32_WCE)
+   char *pathname;
+ #endif
+-  const char *filename = score_filenames[power_conf->difficulty];
++  const char *filename = high_scores_pathname ();
+ 
+   /* allocate a temporary buffer */
+   filedata = memory_allocation (SIZE_OF_SCORES_FILE);
