From: "Yorwba" <yorwb4@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] open-jtalk: patch in default dictionary and voice
Date: Tue, 29 Nov 2022 14:16:19 +0000
Message-ID: <203607.patch.64e40e3f50cb@nixpkgs.nixlore.dev>
In-Reply-To: <203607@nixpkgs.nixlore.dev>
References: <203607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203607/commits/64e40e3f50cb18e8d1b28da39f7b5a6cec36a9e2
X-GitHub-Login: Yorwba
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Open JTalk is set up to allow the user to supply
their own dictionary and voice files, but the ones
most likely to be used are those published alongside
Open JTalk itself.

Using them as the defaults makes the program a lot
more convenient to use.
---
 pkgs/by-name/op/open-jtalk/dic-path.patch   | 22 +++++++++++++++++++++
 pkgs/by-name/op/open-jtalk/package.nix      | 11 +++++++++++
 pkgs/by-name/op/open-jtalk/voice-path.patch | 22 +++++++++++++++++++++
 3 files changed, 55 insertions(+)
 create mode 100644 pkgs/by-name/op/open-jtalk/dic-path.patch
 create mode 100644 pkgs/by-name/op/open-jtalk/voice-path.patch

diff --git a/pkgs/by-name/op/open-jtalk/dic-path.patch b/pkgs/by-name/op/open-jtalk/dic-path.patch
new file mode 100644
index 000000000000..b22ab5780f14
--- /dev/null
+++ b/pkgs/by-name/op/open-jtalk/dic-path.patch
@@ -0,0 +1,22 @@
+diff --git a/bin/open_jtalk.c b/bin/open_jtalk.c
+index 0215e94..dd1e46f 100644
+--- a/bin/open_jtalk.c
++++ b/bin/open_jtalk.c
+@@ -240,7 +240,7 @@ static void usage()
+    fprintf(stderr,
+            "  options:                                                                   [  def][ min-- max]\n");
+    fprintf(stderr,
+-           "    -x  dir        : dictionary directory                                    [  N/A]\n");
++           "    -x  dir        : dictionary directory [ @out@/dic]\n");
+    fprintf(stderr,
+            "    -m  htsvoice   : HTS voice files                                         [  N/A]\n");
+    fprintf(stderr,
+@@ -288,7 +288,7 @@ int main(int argc, char **argv)
+    Open_JTalk open_jtalk;
+ 
+    /* dictionary directory */
+-   char *dn_dict = NULL;
++   char *dn_dict = "@out@/dic";
+ 
+    /* HTS voice */
+    char *fn_voice = NULL;
diff --git a/pkgs/by-name/op/open-jtalk/package.nix b/pkgs/by-name/op/open-jtalk/package.nix
index ee54c8e97a3c..4087a2be7229 100644
--- a/pkgs/by-name/op/open-jtalk/package.nix
+++ b/pkgs/by-name/op/open-jtalk/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchurl,
   hts-engine,
+  hts-voice-nitech-jp-atr503-m001,
 }:
 
 stdenv.mkDerivation rec {
@@ -14,6 +15,16 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-IP3GrrbHV4ZgNKvBdYIFc9tD5ChHB8hm/NAsjsGN5x8=";
   };
 
+  # set defaults for dictionary and voice files
+  patches = [
+    ./dic-path.patch
+    ./voice-path.patch
+  ];
+  voice = "${hts-voice-nitech-jp-atr503-m001}/share/hts-voice/nitech_jp_atr503_m001.htsvoice";
+  postPatch = ''
+    substituteAllInPlace bin/open_jtalk.c
+  '';
+
   buildInputs = [ hts-engine ];
 
   configureFlags = [
diff --git a/pkgs/by-name/op/open-jtalk/voice-path.patch b/pkgs/by-name/op/open-jtalk/voice-path.patch
new file mode 100644
index 000000000000..6aa22f7fd733
--- /dev/null
+++ b/pkgs/by-name/op/open-jtalk/voice-path.patch
@@ -0,0 +1,22 @@
+diff --git a/bin/open_jtalk.c b/bin/open_jtalk.c
+index dd1e46f..2e88eb1 100644
+--- a/bin/open_jtalk.c
++++ b/bin/open_jtalk.c
+@@ -242,7 +242,7 @@ static void usage()
+    fprintf(stderr,
+            "    -x  dir        : dictionary directory [ @out@/dic]\n");
+    fprintf(stderr,
+-           "    -m  htsvoice   : HTS voice files                                         [  N/A]\n");
++           "    -m  htsvoice   : HTS voice files [ @voice@]\n");
+    fprintf(stderr,
+            "    -ow s          : filename of output wav audio (generated speech)         [  N/A]\n");
+    fprintf(stderr,
+@@ -291,7 +291,7 @@ int main(int argc, char **argv)
+    char *dn_dict = "@out@/dic";
+ 
+    /* HTS voice */
+-   char *fn_voice = NULL;
++   char *fn_voice = "@voice@";
+ 
+    /* input text file name */
+    FILE *txtfp = stdin;
