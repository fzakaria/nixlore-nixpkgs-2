From: "Deven Lahoti" <deven.lahoti@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pulseaudio: allow custom ALSA profile and paths directories
Date: Wed, 04 Nov 2020 02:01:20 +0000
Message-ID: <102691.patch.6a70a18a9681@nixpkgs.nixlore.dev>
In-Reply-To: <102691@nixpkgs.nixlore.dev>
References: <102691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102691/commits/6a70a18a96813b536730e343f6ce8d40e9c30af1
X-GitHub-Login: dmanam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

adapted from https://releases.nixos.org/nix-dev/2015-November/018625.html

This allows overriding of the default PulseAudio ALSA configuration,
which is potentially necessary for sound cards with poor upstream
support, as well as for custom profiles.
---
 pkgs/servers/pulseaudio/custom-dirs.patch | 59 +++++++++++++++++++++++
 pkgs/servers/pulseaudio/default.nix       |  2 +
 2 files changed, 61 insertions(+)
 create mode 100644 pkgs/servers/pulseaudio/custom-dirs.patch

diff --git a/pkgs/servers/pulseaudio/custom-dirs.patch b/pkgs/servers/pulseaudio/custom-dirs.patch
new file mode 100644
index 000000000000..a668b57ff6d3
--- /dev/null
+++ b/pkgs/servers/pulseaudio/custom-dirs.patch
@@ -0,0 +1,59 @@
+diff --git a/src/modules/alsa/alsa-mixer.c b/src/modules/alsa/alsa-mixer.c
+index cd99a75f8..ed4a8f678 100644
+--- a/src/modules/alsa/alsa-mixer.c
++++ b/src/modules/alsa/alsa-mixer.c
+@@ -2573,12 +2573,13 @@ static int path_verify(pa_alsa_path *p) {
+ }
+ 
+ static const char *get_default_paths_dir(void) {
++    char *env = getenv("PA_ALSA_PATHS_DIR");
+ #ifdef HAVE_RUNNING_FROM_BUILD_TREE
+     if (pa_run_from_build_tree())
+         return PA_SRCDIR "/modules/alsa/mixer/paths/";
+     else
+ #endif
+-        return PA_ALSA_PATHS_DIR;
++        return (env ? env : PA_ALSA_PATHS_DIR);
+ }
+ 
+ pa_alsa_path* pa_alsa_path_new(const char *paths_dir, const char *fname, pa_alsa_direction_t direction) {
+@@ -4414,6 +4415,7 @@ pa_alsa_profile_set* pa_alsa_profile_set_new(const char *fname, const pa_channel
+     pa_alsa_profile *p;
+     pa_alsa_mapping *m;
+     pa_alsa_decibel_fix *db_fix;
++    char *env;
+     char *fn;
+     int r;
+     void *state;
+@@ -4459,11 +4461,13 @@ pa_alsa_profile_set* pa_alsa_profile_set_new(const char *fname, const pa_channel
+     if (!fname)
+         fname = "default.conf";
+ 
++    env = getenv("PA_ALSA_PROFILE_SETS_DIR");
++
+     fn = pa_maybe_prefix_path(fname,
+ #ifdef HAVE_RUNNING_FROM_BUILD_TREE
+                               pa_run_from_build_tree() ? PA_SRCDIR "/modules/alsa/mixer/profile-sets/" :
+ #endif
+-                              PA_ALSA_PROFILE_SETS_DIR);
++                              (env ? env : PA_ALSA_PROFILE_SETS_DIR));
+ 
+     r = pa_config_parse(fn, NULL, items, NULL, false, ps);
+     pa_xfree(fn);
+diff --git a/src/tests/alsa-mixer-path-test.c b/src/tests/alsa-mixer-path-test.c
+index ee40587b7..dd5d16bdb 100644
+--- a/src/tests/alsa-mixer-path-test.c
++++ b/src/tests/alsa-mixer-path-test.c
+@@ -15,10 +15,11 @@
+ 
+ /* This function was copied from alsa-mixer.c */
+ static const char *get_default_paths_dir(void) {
++    char *env = getenv("PA_ALSA_PATHS_DIR");
+     if (pa_run_from_build_tree())
+         return PA_SRCDIR "/modules/alsa/mixer/paths/";
+     else
+-        return PA_ALSA_PATHS_DIR;
++        return (env ? env : PA_ALSA_PATHS_DIR);
+ }
+ 
+ static pa_strlist *load_makefile() {
diff --git a/pkgs/servers/pulseaudio/default.nix b/pkgs/servers/pulseaudio/default.nix
index 513249cb7ad5..28f1eebdd23a 100644
--- a/pkgs/servers/pulseaudio/default.nix
+++ b/pkgs/servers/pulseaudio/default.nix
@@ -40,6 +40,8 @@ stdenv.mkDerivation rec {
 
   outputs = [ "out" "dev" ];
 
+  patches = [ ./custom-dirs.patch ];
+
   nativeBuildInputs = [ pkgconfig autoreconfHook makeWrapper perlPackages.perl perlPackages.XMLParser ];
 
   propagatedBuildInputs =
