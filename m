From: =?utf-8?q?James_=E2=80=98Twey=E2=80=99_Kay?= <twey@twey.co.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mailpile: 1.0.0rc2 -> 1.0.0rc6
Date: Sun, 06 Sep 2020 03:34:14 +0000
Message-ID: <97274.patch.f335cbd40e54@nixpkgs.nixlore.dev>
In-Reply-To: <97274@nixpkgs.nixlore.dev>
References: <97274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97274/commits/f335cbd40e5490b6e3f356db5d85b1f1c57c0d4e
X-GitHub-Login: Twey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../mailreaders/mailpile/default.nix          | 32 +++++++++++++------
 .../mailreaders/mailpile/underscores.patch    | 29 +++++++++++++++++
 2 files changed, 52 insertions(+), 9 deletions(-)
 create mode 100644 pkgs/applications/networking/mailreaders/mailpile/underscores.patch

diff --git a/pkgs/applications/networking/mailreaders/mailpile/default.nix b/pkgs/applications/networking/mailreaders/mailpile/default.nix
index 6bd0995623db..c471543ac4ec 100644
--- a/pkgs/applications/networking/mailreaders/mailpile/default.nix
+++ b/pkgs/applications/networking/mailreaders/mailpile/default.nix
@@ -1,14 +1,21 @@
-{ stdenv, fetchFromGitHub, python2Packages, gnupg1orig, openssl, git }:
+{ stdenv
+, fetchFromGitHub
+, python2Packages
+, gnupg
+, openssl
+, git
+, tor
+}:
 
 python2Packages.buildPythonApplication rec {
   pname = "mailpile";
-  version = "1.0.0rc2";
+  version = "1.0.0rc6";
 
   src = fetchFromGitHub {
     owner = "mailpile";
     repo = "Mailpile";
     rev = version;
-    sha256 = "1z5psh00fjr8gnl4yjcl4m9ywfj24y1ffa2rfb5q8hq4ksjblbdj";
+    sha256 = "13pj494dx5gjf6x4bazh586vqmaqq8ycvw2k65280md1yc79b6l1";
   };
 
   postPatch = ''
@@ -22,17 +29,27 @@ python2Packages.buildPythonApplication rec {
     appdirs
     cryptography
     fasteners
-    gnupg1orig
+    gnupg
     jinja2
     pgpdump
     pillow
-    python2Packages.lxml
+    lxml
     spambayes
+    stem
+    pysocks
+    icalendar
+    imgsize
   ];
 
+  patches = [ ./underscores.patch ];
+
   postInstall = ''
     wrapProgram $out/bin/mailpile \
-      --prefix PATH ":" "${stdenv.lib.makeBinPath [ gnupg1orig openssl ]}" \
+      --set-default MAILPILE_GNUPG "${gnupg}/bin/gpg" \
+      --set-default MAILPILE_GNUPG_GA "${gnupg}/bin/gpg-agent" \
+      --set-default MAILPILE_GNUPG_DM "${gnupg}/bin/dirmngr" \
+      --set-default MAILPILE_OPENSSL "${openssl}/bin/openssl" \
+      --set-default MAILPILE_TOR "${tor}/bin/tor" \
       --set-default MAILPILE_SHARED "$out/share/mailpile"
   '';
 
@@ -45,8 +62,5 @@ python2Packages.buildPythonApplication rec {
     license = [ licenses.asl20 licenses.agpl3 ];
     platforms = platforms.linux;
     maintainers = [ maintainers.domenkozar ];
-    knownVulnerabilities = [
-      "Numerous and uncounted, upstream has requested we not package it. See more: https://github.com/NixOS/nixpkgs/pull/23058#issuecomment-283515104"
-    ];
   };
 }
diff --git a/pkgs/applications/networking/mailreaders/mailpile/underscores.patch b/pkgs/applications/networking/mailreaders/mailpile/underscores.patch
new file mode 100644
index 000000000000..99ecc137686e
--- /dev/null
+++ b/pkgs/applications/networking/mailreaders/mailpile/underscores.patch
@@ -0,0 +1,29 @@
+diff --git a/mailpile/crypto/gpgi.py b/mailpile/crypto/gpgi.py
+index fbe061ef..c5ed12a0 100644
+--- a/mailpile/crypto/gpgi.py
++++ b/mailpile/crypto/gpgi.py
+@@ -640,8 +640,8 @@ class GnuPG:
+ 
+         if version > (2, 1, 11):
+             binaries = mailpile.platforms.DetectBinaries()
+-            for which, setting in (('GnuPG/dm', 'dirmngr-program'),
+-                                   ('GnuPG/ga', 'agent-program')):
++            for which, setting in (('GnuPG_dm', 'dirmngr-program'),
++                                   ('GnuPG_ga', 'agent-program')):
+                 if which in binaries:
+                     args.insert(1, "--%s=%s" % (setting, binaries[which]))
+                 else:
+diff --git a/mailpile/platforms.py b/mailpile/platforms.py
+index b1e73d79..eff87fb1 100644
+--- a/mailpile/platforms.py
++++ b/mailpile/platforms.py
+@@ -17,8 +17,8 @@ BINARIES = {}
+ # they are available/working.
+ BINARIES_WANTED = {
+     'GnuPG':    ['gpg', '--version'],
+-    'GnuPG/dm': ['dirmngr', '--version'],
+-    'GnuPG/ga': ['gpg-agent', '--version'],
++    'GnuPG_dm': ['dirmngr', '--version'],
++    'GnuPG_ga': ['gpg-agent', '--version'],
+     'OpenSSL':  ['openssl', 'version'],
+     'Tor':      ['tor', '--version']}
