From: "Elias Probst" <mail@eliasprobst.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] imapsync: 1.727 -> 2.140
Date: Sun, 27 Jun 2021 21:29:20 +0000
Message-ID: <128462.patch.f21ca1c21124@nixpkgs.nixlore.dev>
In-Reply-To: <128462@nixpkgs.nixlore.dev>
References: <128462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128462/commits/f21ca1c211240a0cf4c4e86c2df9de6571b3a953
X-GitHub-Login: eliasp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- drop not required/problematic deps PAR::Packer and App::cpanminus
  from pre-requisites check
- create "W" directory required for "pod2man" output
- update buildInputs for this release
---
 pkgs/tools/networking/imapsync/default.nix    | 13 +++++++---
 .../networking/imapsync/patch-makefile.patch  | 12 +++++++++
 .../imapsync/patch-prerequisites.patch        | 26 +++++++++++++++++++
 3 files changed, 47 insertions(+), 4 deletions(-)
 create mode 100644 pkgs/tools/networking/imapsync/patch-makefile.patch
 create mode 100644 pkgs/tools/networking/imapsync/patch-prerequisites.patch

diff --git a/pkgs/tools/networking/imapsync/default.nix b/pkgs/tools/networking/imapsync/default.nix
index 56c772d693ff..ccd8d8795ed2 100644
--- a/pkgs/tools/networking/imapsync/default.nix
+++ b/pkgs/tools/networking/imapsync/default.nix
@@ -2,14 +2,19 @@
 
 stdenv.mkDerivation rec {
   pname = "imapsync";
-  version = "1.727";
+  version = "2.140";
   src = fetchFromGitHub {
     owner = pname;
     repo = pname;
     rev = "${pname}-${version}";
-    sha256 = "0ckd968aimrxr6w7p6y67xspjbc9yijv7s7pc2yaricxxg26pg3q";
+    sha256 = "1k4rf582c3434yxj9brsjz0awakd84xwikghyq0h54darqwfm23j";
   };
 
+  patches = [
+    ./patch-makefile.patch
+    ./patch-prerequisites.patch
+  ];
+
   makeFlags = [ "PREFIX=${placeholder "out"}" ];
 
   postInstall = ''
@@ -18,10 +23,10 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [ makeWrapper ];
 
-  buildInputs = with perlPackages; [ perl openssl MailIMAPClient TermReadKey
+  buildInputs = with perlPackages; [ perl openssl CGI EncodeIMAPUTF7 FileTail ModuleScanDeps PackageStashXS MailIMAPClient TermReadKey
     IOSocketSSL DigestHMAC URI FileCopyRecursive IOTee UnicodeString
     DataUniqid JSONWebToken TestMockGuard LWP CryptOpenSSLRSA
-    LWPProtocolHttps Readonly TestPod TestMockObject ParseRecDescent
+    LWPProtocolHttps Readonly RegexpCommon SysMemInfo TestDeep TestFatal TestPod TestRequires TestMockObject ParseRecDescent
     IOSocketInet6 NTLM
   ] ++ [ procps ];
 
diff --git a/pkgs/tools/networking/imapsync/patch-makefile.patch b/pkgs/tools/networking/imapsync/patch-makefile.patch
new file mode 100644
index 000000000000..82e49e224962
--- /dev/null
+++ b/pkgs/tools/networking/imapsync/patch-makefile.patch
@@ -0,0 +1,12 @@
+diff --git a/Makefile b/Makefile
+index 6046a6b..adc9a8d 100644
+--- a/Makefile
++++ b/Makefile
+@@ -160,6 +160,7 @@ clean_man:
+ 	rm -f  W/imapsync.1
+ 
+ W/imapsync.1: imapsync
++	mkdir -p W
+ 	pod2man imapsync > W/imapsync.1
+ 
+ install: testp W/imapsync.1
diff --git a/pkgs/tools/networking/imapsync/patch-prerequisites.patch b/pkgs/tools/networking/imapsync/patch-prerequisites.patch
new file mode 100644
index 000000000000..263f652f00b5
--- /dev/null
+++ b/pkgs/tools/networking/imapsync/patch-prerequisites.patch
@@ -0,0 +1,26 @@
+diff --git a/INSTALL.d/prerequisites_imapsync b/INSTALL.d/prerequisites_imapsync
+index bbac1f4..46c72b8 100755
+--- a/INSTALL.d/prerequisites_imapsync
++++ b/INSTALL.d/prerequisites_imapsync
+@@ -3,7 +3,6 @@
+ # $Id: prerequisites_imapsync,v 1.35 2019/11/27 15:58:46 gilles Exp gilles $
+ 
+ MODULES_MANDATORY='
+-App::cpanminus
+ Authen::NTLM
+ CGI
+ Compress::Zlib
+@@ -36,7 +35,6 @@ Module::ScanDeps
+ Net::SSLeay
+ Package::Stash
+ Package::Stash::XS
+-PAR::Packer
+ Parse::RecDescent
+ Pod::Usage
+ Readonly
+@@ -285,5 +283,4 @@ then
+         search_modules_any "$@"
+ fi
+ 
+-test_cpanm
+ exit $EXIT
