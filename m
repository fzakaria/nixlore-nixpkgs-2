From: "Quag" <quaggy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nututils: init at unstable-2020-11-06
Date: Sun, 02 Oct 2022 17:33:29 +0000
Message-ID: <194103.patch.09592fee8053@nixpkgs.nixlore.dev>
In-Reply-To: <194103@nixpkgs.nixlore.dev>
References: <194103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194103/commits/09592fee8053986c45e50d2e232b93b6b65bc9bb
X-GitHub-Login: quag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nu/nututils/package.nix  | 28 +++++++++++++++++++++++++++
 pkgs/by-name/nu/nututils/prefix.patch | 10 ++++++++++
 2 files changed, 38 insertions(+)
 create mode 100644 pkgs/by-name/nu/nututils/package.nix
 create mode 100644 pkgs/by-name/nu/nututils/prefix.patch

diff --git a/pkgs/by-name/nu/nututils/package.nix b/pkgs/by-name/nu/nututils/package.nix
new file mode 100644
index 000000000000..d202bd4fde4e
--- /dev/null
+++ b/pkgs/by-name/nu/nututils/package.nix
@@ -0,0 +1,28 @@
+{ stdenv
+, lib
+, fetchgit
+}:
+stdenv.mkDerivation rec {
+  pname = "nututils";
+  version = "unstable-2020-11-06";
+
+  src = fetchgit {
+    url = "https://git.ffmpeg.org/nut.git";
+    rev = "12f6a7af3e0f34fd957cf078b66f072d3dc695b3";
+    hash = "sha256-MlBSIQd3JklrtnImDmta72jpaBQbMOWHDEwgklYV9PE=";
+  };
+
+  sourceRoot = "${src.name}/src/trunk";
+  patches = [ ./prefix.patch ];
+  dontConfigure = true;
+  makeFlags = [ "prefix=$(out)" ];
+  installTargets = "install-nututils";
+
+  meta = {
+    description = "Utils for the NUT video container format";
+    homepage = "https://git.ffmpeg.org/gitweb/nut.git";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.quag ];
+    platforms = lib.platforms.linux;
+  };
+}
diff --git a/pkgs/by-name/nu/nututils/prefix.patch b/pkgs/by-name/nu/nututils/prefix.patch
new file mode 100644
index 000000000000..f114e0b51a92
--- /dev/null
+++ b/pkgs/by-name/nu/nututils/prefix.patch
@@ -0,0 +1,10 @@
+diff --git a/config.mak b/config.mak
+index 7d88c34..65aa7b1 100644
+--- a/config.mak
++++ b/config.mak
+@@ -1,5 +1,3 @@
+-PREFIX = /usr/local
+-prefix = $(DESTDIR)$(PREFIX)
+ 
+ #CFLAGS += -DDEBUG
+ 
