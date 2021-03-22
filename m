From: "timor" <timor.dd@googlemail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gatotray: init at 3.3
Date: Mon, 22 Mar 2021 13:08:50 +0000
Message-ID: <117224.patch.3d565d39df75@nixpkgs.nixlore.dev>
In-Reply-To: <117224@nixpkgs.nixlore.dev>
References: <117224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117224/commits/3d565d39df750a01548894c3f2ecb98a0a92e870
X-GitHub-Login: timor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 ...001-Fix-issue-4-free-invalid-pointer.patch | 25 +++++++++++
 pkgs/tools/system/gatotray/default.nix        | 43 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 3 files changed, 70 insertions(+)
 create mode 100644 pkgs/tools/system/gatotray/0001-Fix-issue-4-free-invalid-pointer.patch
 create mode 100644 pkgs/tools/system/gatotray/default.nix

diff --git a/pkgs/tools/system/gatotray/0001-Fix-issue-4-free-invalid-pointer.patch b/pkgs/tools/system/gatotray/0001-Fix-issue-4-free-invalid-pointer.patch
new file mode 100644
index 000000000000..4653e5996aa2
--- /dev/null
+++ b/pkgs/tools/system/gatotray/0001-Fix-issue-4-free-invalid-pointer.patch
@@ -0,0 +1,25 @@
+From 31fac126851f1ee10ab5e45a392f840c26fb9f01 Mon Sep 17 00:00:00 2001
+From: gatopeich <gatoguan-os@yahoo.com>
+Date: Sun, 21 Mar 2021 22:14:04 +0000
+Subject: [PATCH] Fix issue #4 (free(): invalid pointer)
+
+---
+diff --git a/settings.c b/settings.c
+index 221b27c..ffedd06 100644
+--- a/settings.c
++++ b/settings.c
+@@ -144,9 +144,9 @@ void pref_init()
+     for(PrefString* s=pref_strings; s < pref_strings+G_N_ELEMENTS(pref_strings); s++)
+     {
+         GError* gerror = NULL;
+-        *s->value = s->default_value;
+         gchar* value = g_key_file_get_string(pref_file, "Options", s->description, &gerror);
+-        if(!gerror) *s->value = value;
++        if (!gerror) *s->value = value;
++        else *s->value = g_strdup(s->default_value);
+     }
+     preferences_changed();
+ }
+-- 
+2.25.4
+
diff --git a/pkgs/tools/system/gatotray/default.nix b/pkgs/tools/system/gatotray/default.nix
new file mode 100644
index 000000000000..0c219338a903
--- /dev/null
+++ b/pkgs/tools/system/gatotray/default.nix
@@ -0,0 +1,43 @@
+{ stdenv, lib, pkg-config, gdk-pixbuf, gtk2, fetchFromGitHub }:
+
+stdenv.mkDerivation rec {
+  pname = "gatotray";
+  version = "3.3";
+
+  src = fetchFromGitHub {
+    owner = "gatopeich";
+    repo = "gatotray";
+    rev = "v${version}";
+    sha256 = "08hy1zyq0nkrhmp599x6k0sn93a4484yi2lfgl0xf25lwdsrsyr5";
+  };
+
+  # Fix https://github.com/gatopeich/gatotray/issues/4 for latest stable version
+  patches = [ ./0001-Fix-issue-4-free-invalid-pointer.patch ];
+
+  postPatch = ''
+    # Substitute hard-coded install destinations
+    substituteInPlace Makefile \
+      --replace /usr/local/bin $out/bin \
+      --replace /usr/share/ $out/share/
+
+    # Leave stripping to fixup phase
+    sed -i "/strip/d" Makefile
+  '';
+
+  nativeBuildInputs = [ pkg-config ];
+  buildInputs = [ gdk-pixbuf gtk2 ];
+
+  dontConfigure = true;
+
+  preInstall = ''
+    mkdir -p $out/bin $out/share/applications $out/share/icons
+  '';
+
+  meta = with lib; {
+    description = "A lightweight graphical system tray CPU monitor";
+    homepage = "https://github.com/gatopeich/gatotray";
+    license = licenses.cc-by-30;
+    maintainers = [ maintainers.timor ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6990a193ff02..2e3e1396f457 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4553,6 +4553,8 @@ in
 
   garmintools = callPackage ../development/libraries/garmintools {};
 
+  gatotray = callPackage ../tools/system/gatotray { };
+
   gau = callPackage ../tools/security/gau { };
 
   gauge = callPackage ../development/tools/gauge { };
