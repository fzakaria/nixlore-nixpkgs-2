From: "JK Cueaz" <vcs@cueaz.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nnn: fix file mime opts on darwin
Date: Fri, 14 Jul 2023 17:17:09 +0000
Message-ID: <243519.patch.70680e8dc736@nixpkgs.nixlore.dev>
In-Reply-To: <243519@nixpkgs.nixlore.dev>
References: <243519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243519/commits/70680e8dc7369e643a482d11d01613d27f61a3cd
X-GitHub-Login: cueaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Resolves: #243503
Signed-off-by: cueaz <vcs@cueaz.com>
---
 .../nnn/darwin-fix-file-mime-opts.patch           | 15 +++++++++++++++
 pkgs/applications/file-managers/nnn/default.nix   |  4 ++++
 2 files changed, 19 insertions(+)
 create mode 100644 pkgs/applications/file-managers/nnn/darwin-fix-file-mime-opts.patch

diff --git a/pkgs/applications/file-managers/nnn/darwin-fix-file-mime-opts.patch b/pkgs/applications/file-managers/nnn/darwin-fix-file-mime-opts.patch
new file mode 100644
index 000000000000..f1bf71e6b912
--- /dev/null
+++ b/pkgs/applications/file-managers/nnn/darwin-fix-file-mime-opts.patch
@@ -0,0 +1,15 @@
+diff --git a/src/nnn.c b/src/nnn.c
+index b3c0f986..c74e1ec9 100644
+--- a/src/nnn.c
++++ b/src/nnn.c
+@@ -508,9 +508,7 @@ alignas(max_align_t) static char g_pipepath[TMP_LEN_MAX];
+ static runstate g_state;
+ 
+ /* Options to identify file MIME */
+-#if defined(__APPLE__)
+-#define FILE_MIME_OPTS "-bIL"
+-#elif !defined(__sun) /* no MIME option for 'file' */
++#if !defined(__sun) /* no MIME option for 'file' */
+ #define FILE_MIME_OPTS "-biL"
+ #endif
+ 
diff --git a/pkgs/applications/file-managers/nnn/default.nix b/pkgs/applications/file-managers/nnn/default.nix
index 4c3fab6484c9..6386018348a0 100644
--- a/pkgs/applications/file-managers/nnn/default.nix
+++ b/pkgs/applications/file-managers/nnn/default.nix
@@ -34,6 +34,10 @@ stdenv.mkDerivation (finalAttrs: {
   };
 
   patches = [
+    # Nix-specific: ensure nnn passes correct arguments to the Nix file command on Darwin.
+    # By default, nnn expects the macOS default file command, not the one provided by Nix.
+    # However, both commands use different arguments to obtain the MIME type.
+    ./darwin-fix-file-mime-opts.patch
     # FIXME: remove for next release
     (fetchpatch {
       url = "https://github.com/jarun/nnn/commit/20e944f5e597239ed491c213a634eef3d5be735e.patch";
