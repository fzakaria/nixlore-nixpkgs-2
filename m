From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/13] lib.licenses: add SPDX exceptions
Date: Sun, 06 Mar 2022 23:21:46 +0000
Message-ID: <163077.patch.7053a01eb9d6@nixpkgs.nixlore.dev>
In-Reply-To: <163077@nixpkgs.nixlore.dev>
References: <163077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163077/commits/7053a01eb9d638820a324725e0e3b965b739710a
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add most SPDX license exceptions as a separate section in licenses.nix
Upstream reference: https://spdx.org/licenses/exceptions-index.html

And move `gpl2Classpath`, `gpl2ClasspathPlus`, `gpl3ClasspathPlus`,
`qwt` and `wxWindows` to the section of deprecated license identifiers.
---
 lib/licenses.nix | 227 ++++++++++++++++++++++++++++++++++++++++-------
 1 file changed, 196 insertions(+), 31 deletions(-)

diff --git a/lib/licenses.nix b/lib/licenses.nix
index b9310ef6c5b8..6cf560c6a70f 100644
--- a/lib/licenses.nix
+++ b/lib/licenses.nix
@@ -404,16 +404,6 @@ in mkLicense lset) ({
     fullName = "GNU General Public License v2.0 only";
   };
 
-  gpl2Classpath = {
-    spdxId = "GPL-2.0-with-classpath-exception";
-    fullName = "GNU General Public License v2.0 only (with Classpath exception)";
-  };
-
-  gpl2ClasspathPlus = {
-    fullName = "GNU General Public License v2.0 or later (with Classpath exception)";
-    url = "https://fedoraproject.org/wiki/Licensing/GPL_Classpath_Exception";
-  };
-
   gpl2Oss = {
     fullName = "GNU General Public License version 2 only (with OSI approved licenses linking exception)";
     url = "https://www.mysql.com/about/legal/licensing/foss-exception";
@@ -434,11 +424,6 @@ in mkLicense lset) ({
     fullName = "GNU General Public License v3.0 or later";
   };
 
-  gpl3ClasspathPlus = {
-    fullName = "GNU General Public License v3.0 or later (with Classpath exception)";
-    url = "https://fedoraproject.org/wiki/Licensing/GPL_Classpath_Exception";
-  };
-
   hpnd = {
     spdxId = "HPND";
     fullName = "Historic Permission Notice and Disclaimer";
@@ -565,11 +550,6 @@ in mkLicense lset) ({
     url = "https://opensource.franz.com/preamble.html";
   };
 
-  llvm-exception = {
-    spdxId = "LLVM-exception";
-    fullName = "LLVM Exception"; # LLVM exceptions to the Apache 2.0 License
-  };
-
   lppl12 = {
     spdxId = "LPPL-1.2";
     fullName = "LaTeX Project Public License v1.2";
@@ -743,11 +723,6 @@ in mkLicense lset) ({
     fullName = "Q Public License 1.0";
   };
 
-  qwt = {
-    fullName = "Qwt License, Version 1.0";
-    url = "https://qwt.sourceforge.io/qwtlicense.html";
-  };
-
   ruby = {
     spdxId = "Ruby";
     fullName = "Ruby License";
@@ -875,11 +850,6 @@ in mkLicense lset) ({
     fullName = "Do What The F*ck You Want To Public License";
   };
 
-  wxWindows = {
-    spdxId = "wxWindows";
-    fullName = "wxWindows Library Licence, Version 3.1";
-  };
-
   xfig = {
     fullName = "xfig";
     url = "http://mcj.sourceforge.net/authors.html#xfig"; # https is broken
@@ -899,8 +869,178 @@ in mkLicense lset) ({
     spdxId = "ZPL-2.1";
     fullName = "Zope Public License 2.1";
   };
+
 } // {
-  # TODO: remove legacy aliases
+  /*
+    Below is the list of known license exceptions introduced with SPDX 2.0
+    https://spdx.org/licenses/exceptions-index.html
+  */
+
+  autoconf-exception2 = {
+    spdxId = "Autoconf-exception-2.0"; # Typically used with GPL-2.0
+    fullName = "Autoconf exception 2.0";
+  };
+
+  autoconf-exception3 = {
+    spdxId = "Autoconf-exception-3.0"; # Typically used with GPL-3.0
+    fullName = "Autoconf exception 3.0";
+  };
+
+  bison-exception = {
+    spdxId = "Bison-exception-2.2"; # Typically used with GPL-2.0 or GPL-3.0
+    fullName = "Bison exception 2.2";
+  };
+
+  classpath-exception = {
+    spdxId = "Classpath-exception-2.0"; # Applies to GPL-2.0 / GPL-3.0
+    fullName = "Classpath exception 2.0";
+  };
+
+  clisp-exception = {
+    spdxId = "CLISP-exception-2.0"; # Typically used with GPL-2.0
+    fullName = "CLISP exception 2.0";
+  };
+
+  fltk-exception = {
+    spdxId = "FLTK-exception"; # Applies to LGPL-2.0-only
+    fullName = "FLTK exception";
+  };
+
+  font-exception = {
+    spdxId = "Font-exception-2.0"; # Typically used with GPL-2.0-or-later
+    fullName = "Font exception 2.0";
+  };
+
+  gcc-exception2 = {
+    spdxId = "GCC-exception-2.0"; # Typically used with GPL-2.0-or-later
+    fullName = "GCC Runtime Library exception 2.0";
+  };
+
+  gcc-exception31 = {
+    spdxId = "GCC-exception-3.1"; # Typically used with GPL-3.0
+    fullName = "GCC Runtime Library exception 3.1";
+  };
+
+  gpl3-linking-exception = {
+    spdxId = "GPL-3.0-linking-exception"; # Applies to GPL-3.0
+    fullName = "GPL-3.0 Linking Exception";
+  };
+
+  gpl3-linking-source-exception = {
+    spdxId = "GPL-3.0-linking-source-exception"; # Applies to GPL-3.0
+    fullName = "GPL-3.0 Linking Exception (with Corresponding Source)";
+  };
+
+  gplcc-exception = {
+    spdxId = "GPL-CC-1.0"; # Applies to GPL-2.0 / LGPL-2.0 / LGPL-2.1
+    fullName = "GPL Cooperation Commitment 1.0";
+  };
+
+  i2p-exception = {
+    spdxId = "i2p-gpl-java-exception"; # Typically used with GPL-2.0-or-later
+    fullName = "i2p GPL+Java Exception";
+  };
+
+  javamail-exception = {
+    spdxId = "gnu-javamail-exception"; # Typically used with GPL (any version)
+    fullName = "GNU JavaMail exception";
+  };
+
+  lgpl3-linking-exception = {
+    spdxId = "LGPL-3.0-linking-exception"; # Applies to LGPL-3.0
+    fullName = "LGPL-3.0 Linking Exception";
+  };
+
+  libtool-exception = {
+    spdxId = "Libtool-exception"; # Applies to GPL-2.0-or-later
+    fullName = "Libtool Exception";
+  };
+
+  linux-syscall-exception = {
+    spdxId = "Linux-syscall-note"; # Applies to GPL-2.0-only
+    fullName = "Linux Syscall Note";
+  };
+
+  llvm-exception = {
+    spdxId = "LLVM-exception"; # Applies to Apache-2.0
+    fullName = "LLVM Exception"; # LLVM exceptions to the Apache 2.0 License
+  };
+
+  lzma-exception = {
+    spdxId = "LZMA-exception"; # Applies to CPL-1.0
+    fullName = "LZMA exception";
+  };
+
+  mif-exception = {
+    spdxId = "mif-exception"; # Typically used with GPL-2.0
+    fullName = "Macros and Inline Functions Exception";
+  };
+
+  ocaml-exception = {
+    spdxId = "OCaml-LGPL-linking-exception"; # Applies to LGPL-2.0-or-later
+    fullName = "OCaml LGPL Linking Exception";
+  };
+
+  opencascade-exception = {
+    spdxId = "OCCT-exception-1.0"; # Applies to LGPL-2.1
+    fullName = "Open CASCADE Exception 1.0";
+  };
+
+  openjdk-assembly-exception = {
+    spdxId = "OpenJDK-assembly-exception-1.0"; # Applies to GPL-2.0-only
+    fullName = "OpenJDK Assembly exception 1.0";
+  };
+
+  openvpn-openssl-exception = {
+    spdxId = "openvpn-openssl-exception"; # Typically used with GPL 2.0
+    fullName = "OpenVPN OpenSSL Exception";
+  };
+
+  pspdf-exception = {
+    spdxId = "PS-or-PDF-font-exception-20170817"; # Applies to AGPL-3.0
+    fullName = "PS/PDF font exception (2017-08-17)";
+  };
+
+  qtgpl-exception = {
+    spdxId = "Qt-GPL-exception-1.0"; # Typically used with the GPL-3.0
+    fullName = "Qt GPL exception 1.0";
+  };
+
+  qtlgpl-exception = {
+    spdxId = "Qt-LGPL-exception-1.1"; # Applies to LGPL-2.1
+    fullName = "Qt LGPL exception 1.1";
+  };
+
+  qwt-exception = {
+    spdxId = "Qwt-exception-1.0"; # Applies to LGPL-2.1
+    fullName = "Qwt exception 1.0";
+  };
+
+  swift-exception = {
+    spdxId = "Swift-exception"; # Applies to Apache-2.0
+    fullName = "Swift Exception";
+  };
+
+  uboot-exception = {
+    spdxId = "u-boot-exception-2.0"; # Typically used with GPL-2.0-or-later
+    fullName = "U-Boot exception 2.0";
+  };
+
+  unifoss-exception = {
+    spdxId = "Universal-FOSS-exception-1.0";
+    fullName = "Universal FOSS Exception, Version 1.0";
+  };
+
+  wx-exception = {
+    spdxId = "WxWindows-exception-3.1"; # Typically used with LGPL-2.0-or-later
+    fullName = "WxWindows Library Exception 3.1";
+  };
+
+} // {
+  /*
+    Below are old SPDX identifiers that were deprecated with SPDX 3.0
+    TODO: remove legacy aliases
+  */
   agpl3 = {
     spdxId = "AGPL-3.0";
     fullName = "GNU Affero General Public License v3.0";
@@ -931,11 +1071,26 @@ in mkLicense lset) ({
     fullName = "GNU General Public License v2.0";
     deprecated = true;
   };
+  gpl2Classpath = {
+    spdxId = "GPL-2.0-with-classpath-exception";
+    fullName = "GNU General Public License v2.0 only (with Classpath exception)";
+    deprecated = true;
+  };
+  gpl2ClasspathPlus = {
+    fullName = "GNU General Public License v2.0 or later (with Classpath exception)";
+    url = "https://fedoraproject.org/wiki/Licensing/GPL_Classpath_Exception";
+    deprecated = true;
+  };
   gpl3 = {
     spdxId = "GPL-3.0";
     fullName = "GNU General Public License v3.0";
     deprecated = true;
   };
+  gpl3ClasspathPlus = {
+    fullName = "GNU General Public License v3.0 or later (with Classpath exception)";
+    url = "https://fedoraproject.org/wiki/Licensing/GPL_Classpath_Exception";
+    deprecated = true;
+  };
   lgpl2 = {
     spdxId = "LGPL-2.0";
     fullName = "GNU Library General Public License v2";
@@ -951,4 +1106,14 @@ in mkLicense lset) ({
     fullName = "GNU Lesser General Public License v3.0";
     deprecated = true;
   };
+  qwt = {
+    fullName = "Qwt License, Version 1.0";
+    url = "https://qwt.sourceforge.io/qwtlicense.html";
+    deprecated = true;
+  };
+  wxWindows = {
+    spdxId = "wxWindows";
+    fullName = "wxWindows Library Licence, Version 3.1";
+    deprecated = true;
+  };
 })
