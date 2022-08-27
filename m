From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] binutils: add BFD_PLUGINS_DIR variable support for runtime plugin discovery
Date: Sat, 27 Aug 2022 22:30:35 +0000
Message-ID: <188544.patch.81150c3bdcf8@nixpkgs.nixlore.dev>
In-Reply-To: <188544@nixpkgs.nixlore.dev>
References: <188544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188544/commits/81150c3bdcf8eb35aa5078113ba5eea8e756b4cf
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/misc/binutils/BFD_PLUGINS_DIR.patch | 24 +++++++++++++++++++
 .../tools/misc/binutils/default.nix           |  3 +++
 2 files changed, 27 insertions(+)
 create mode 100644 pkgs/development/tools/misc/binutils/BFD_PLUGINS_DIR.patch

diff --git a/pkgs/development/tools/misc/binutils/BFD_PLUGINS_DIR.patch b/pkgs/development/tools/misc/binutils/BFD_PLUGINS_DIR.patch
new file mode 100644
index 000000000000..8854cb67b1da
--- /dev/null
+++ b/pkgs/development/tools/misc/binutils/BFD_PLUGINS_DIR.patch
@@ -0,0 +1,24 @@
+--- a/bfd/plugin.c
++++ b/bfd/plugin.c
+@@ -490,9 +490,18 @@ build_plugin_list (bfd *abfd)
+   /* The intent was to search ${libdir}/bfd-plugins for plugins, but
+      unfortunately the original implementation wasn't precisely that
+      when configuring binutils using --libdir.  Search in the proper
+-     path first, then the old one for backwards compatibility.  */
+-  static const char *path[]
+-    = { LIBDIR "/bfd-plugins", BINDIR "/../lib/bfd-plugins" };
++     path first, then the old one for backwards compatibility.
++
++     On top of that user is allowed to extend default search path with
++     BFD_PLUGINS_DIR environment variable. It's useful for cases when
++     modifying system directories is not feasible.
++   */
++  const char *path[] =
++    {
++      getenv ("BFD_PLUGINS_DIR"),
++      LIBDIR "/bfd-plugins",
++      BINDIR "/../lib/bfd-plugins",
++    };
+   struct stat last_st;
+   unsigned int i;
+ 
diff --git a/pkgs/development/tools/misc/binutils/default.nix b/pkgs/development/tools/misc/binutils/default.nix
index 29f17148283b..fd8092396a56 100644
--- a/pkgs/development/tools/misc/binutils/default.nix
+++ b/pkgs/development/tools/misc/binutils/default.nix
@@ -87,6 +87,9 @@ stdenv.mkDerivation {
     #    https://sourceware.org/PR29450
     # Remove once 2.40 releases.
     ./gas-dwarf-zero-PR29451.patch
+
+    # Add an extra path to look up gcc LTO plugin. Used by binutils wrapper.
+    ./BFD_PLUGINS_DIR.patch
   ]
   ++ lib.optional targetPlatform.isiOS ./support-ios.patch
   # This patch was suggested by Nick Clifton to fix
