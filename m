From: "Charlie Hanley" <charles.scott.hanley+git@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/12] blink: 3.2.0 -> 5.1.7
Date: Mon, 06 Sep 2021 19:13:16 +0000
Message-ID: <136924.patch.053d7f9e5d20@nixpkgs.nixlore.dev>
In-Reply-To: <136924@nixpkgs.nixlore.dev>
References: <136924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136924/commits/053d7f9e5d20e8d06bb11f586bba111de0b428ae
X-GitHub-Login: charlieshanley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../instant-messengers/blink/default.nix      |  85 ++++++------
 .../blink/libgnutls-path.patch                |  42 ++++++
 .../blink/python3-application.nix             |  38 ++++++
 .../blink/python3-eventlib.nix                |  34 +++++
 .../blink/python3-gnutls.nix                  |  52 +++++++
 .../blink/python3-msrplib.nix                 |  48 +++++++
 .../blink/python3-otr-dep-name.patch          |  12 ++
 .../instant-messengers/blink/python3-otr.nix  |  51 +++++++
 .../blink/python3-sipsimple.nix               | 129 ++++++++++++++++++
 .../blink/python3-xcaplib.nix                 |  36 +++++
 .../instant-messengers/blink/pythonpath.patch |  49 -------
 11 files changed, 488 insertions(+), 88 deletions(-)
 create mode 100644 pkgs/applications/networking/instant-messengers/blink/libgnutls-path.patch
 create mode 100644 pkgs/applications/networking/instant-messengers/blink/python3-application.nix
 create mode 100644 pkgs/applications/networking/instant-messengers/blink/python3-eventlib.nix
 create mode 100644 pkgs/applications/networking/instant-messengers/blink/python3-gnutls.nix
 create mode 100644 pkgs/applications/networking/instant-messengers/blink/python3-msrplib.nix
 create mode 100644 pkgs/applications/networking/instant-messengers/blink/python3-otr-dep-name.patch
 create mode 100644 pkgs/applications/networking/instant-messengers/blink/python3-otr.nix
 create mode 100644 pkgs/applications/networking/instant-messengers/blink/python3-sipsimple.nix
 create mode 100644 pkgs/applications/networking/instant-messengers/blink/python3-xcaplib.nix
 delete mode 100644 pkgs/applications/networking/instant-messengers/blink/pythonpath.patch

diff --git a/pkgs/applications/networking/instant-messengers/blink/default.nix b/pkgs/applications/networking/instant-messengers/blink/default.nix
index 805278b4e456..260b2117e60a 100644
--- a/pkgs/applications/networking/instant-messengers/blink/default.nix
+++ b/pkgs/applications/networking/instant-messengers/blink/default.nix
@@ -1,68 +1,75 @@
-{ lib, fetchdarcs, python2Packages, libvncserver, zlib
-, gnutls, libvpx, makeDesktopItem, mkDerivationWith }:
+{ lib, python3, libvncserver, xorg, makeDesktopItem, mkDerivationWith
+, fetchdarcs, callPackage }:
 
-mkDerivationWith python2Packages.buildPythonApplication rec {
+with python3.pkgs;
+mkDerivationWith buildPythonApplication rec {
 
   pname = "blink";
-  version = "3.2.0";
+  version = "5.1.7";
 
   src = fetchdarcs {
     url = "http://devel.ag-projects.com/repositories/blink-qt";
-    rev = "release-${version}";
-    sha256 = "19rcwr5scw48qnj79q1pysw95fz9h98nyc3161qy2kph5g7dwkc3";
+    rev = version;
+    sha256 = "sha256-vwUfGfrphEssEceTxkMKSaZkobuZM5o/cLeYMuf9h0U=";
   };
 
-  patches = [ ./pythonpath.patch ];
-  postPatch = ''
-    sed -i 's|@out@|'"''${out}"'|g' blink/resources.py
-  '';
-
-  propagatedBuildInputs = with python2Packages; [
+  propagatedBuildInputs = [
     pyqt5_with_qtwebkit
-    cjson
-    sipsimple
-    twisted
+    python3-application
+    python3-eventlib
+    python3-sipsimple
     google-api-python-client
   ];
 
+  nativeBuildInputs = [
+    cython
+  ];
+
   buildInputs = [
-    python2Packages.cython
-    zlib
     libvncserver
-    libvpx
+    xorg.libxcb
   ];
 
-  desktopItem = makeDesktopItem {
-    name = "Blink";
-    exec = "blink";
-    comment = meta.description;
-    desktopName = "Blink";
-    icon = "blink";
-    genericName = "Instant Messaging";
-    categories = "Internet;";
-  };
+  doCheck = false; # there are none, but test discovery dies trying to import a Windows library
+  pythonImportsCheck = [ "blink" ];
 
   dontWrapQtApps = true;
 
+  preFixup = ''
+    wrapQtApp "$out/bin/blink"
+  '';
+
   postInstall = ''
-    mkdir -p "$out/share/applications"
+    ln -s "${desktopItem}/share/applications" "$out/share/applications"
+
     mkdir -p "$out/share/pixmaps"
-    cp "$desktopItem"/share/applications/* "$out/share/applications"
     cp "$out"/share/blink/icons/blink.* "$out/share/pixmaps"
   '';
 
-  preFixup = ''
-    makeWrapperArgs+=(
-      --prefix "LD_LIBRARY_PATH" ":" "${gnutls.out}/lib"
-      "''${qtWrapperArgs[@]}"
-    )
-  '';
+  desktopItem = makeDesktopItem {
+    name = "Blink";
+    desktopName = "Blink";
+    genericName = "SIP client";
+    comment = meta.description;
+    extraDesktopEntries = { X-GNOME-FullName = "Blink SIP client"; };
+    exec = "blink";
+    icon = "blink";
+    startupNotify = false;
+    terminal = false;
+    categories = "Qt;Network;Telephony";
+  };
 
   meta = with lib; {
-    homepage = "http://icanblink.com/";
-    description = "A state of the art, easy to use SIP client for Voice, Video and IM";
+    homepage = "https://icanblink.com/";
+    description = "Fully featured, easy to use SIP client with a Qt based UI";
+    longDescription = ''
+      Blink is a fully featured SIP client written in Python and built on top of
+      SIP SIMPLE client SDK with a Qt based user interface. Blink provides real
+      time applications based on SIP and related protocols for Audio, Video,
+      Instant Messaging, File Transfers, Desktop Sharing and Presence.
+    '';
     platforms = platforms.linux;
-    license = licenses.gpl3;
-    maintainers = with maintainers; [ pSub ];
+    license = licenses.gpl3Plus;
+    maintainers = with maintainers; [ pSub chanley ];
   };
 }
diff --git a/pkgs/applications/networking/instant-messengers/blink/libgnutls-path.patch b/pkgs/applications/networking/instant-messengers/blink/libgnutls-path.patch
new file mode 100644
index 000000000000..ff9b3aa69328
--- /dev/null
+++ b/pkgs/applications/networking/instant-messengers/blink/libgnutls-path.patch
@@ -0,0 +1,42 @@
+diff --git a/gnutls/library/__init__.py b/gnutls/library/__init__.py
+index c1d898a..b87bd2e 100644
+--- a/gnutls/library/__init__.py
++++ b/gnutls/library/__init__.py
+@@ -18,35 +18,19 @@ def _library_locations(abi_version):
+     system = _get_system_name()
+     if system == "darwin":
+         library_names = ["libgnutls.%d.dylib" % abi_version]
+-        dynamic_loader_env_vars = ["DYLD_LIBRARY_PATH", "LD_LIBRARY_PATH"]
+-        additional_paths = ["/usr/local/lib", "/opt/local/lib", "/sw/lib"]
+     elif system == "windows":
+         library_names = ["libgnutls-%d.dll" % abi_version]
+-        dynamic_loader_env_vars = ["PATH"]
+-        additional_paths = ["."]
+     elif system == "cygwin":
+         library_names = ["cyggnutls-%d.dll" % abi_version]
+-        dynamic_loader_env_vars = ["LD_LIBRARY_PATH"]
+-        additional_paths = ["/usr/bin"]
+     else:
+         # Debian uses libgnutls-deb0.so.28, go figure
+         library_names = [
+             "libgnutls.so.%d" % abi_version,
+             "libgnutls-deb0.so.%d" % abi_version,
+         ]
+-        dynamic_loader_env_vars = ["LD_LIBRARY_PATH"]
+-        additional_paths = ["/usr/local/lib"]
+     for library_name in library_names:
+-        for path in (
+-            path
+-            for env_var in dynamic_loader_env_vars
+-            for path in os.environ.get(env_var, "").split(":")
+-            if os.path.isdir(path)
+-        ):
+-            yield os.path.join(path, library_name)
+-        yield library_name
+-        for path in additional_paths:
+-            yield os.path.join(path, library_name)
++        path = "@gnutlslib@"
++        yield os.path.join(path, library_name)
+ 
+ 
+ def _load_library(abi_versions):
diff --git a/pkgs/applications/networking/instant-messengers/blink/python3-application.nix b/pkgs/applications/networking/instant-messengers/blink/python3-application.nix
new file mode 100644
index 000000000000..bbcaaece0c6f
--- /dev/null
+++ b/pkgs/applications/networking/instant-messengers/blink/python3-application.nix
@@ -0,0 +1,38 @@
+{ lib, isPy3k, buildPythonPackage, fetchFromGitHub, zope_interface, twisted, ... }:
+
+buildPythonPackage rec {
+  pname = "python3-application";
+  version = "3.0.3";
+
+  src = fetchFromGitHub {
+    owner = "AGProjects";
+    repo = "python3-application";
+    rev = "8209f3334c9b603fc81509333c38909755f663db";
+    sha256 = "sha256-hZeG5y/fDTy7EuSkFG8ruMGwK5UaqUv8I3bj4Egyl6A=";
+  };
+
+  propagatedBuildInputs = [ zope_interface twisted ];
+
+  disabled = !isPy3k;
+
+  pythonImportsCheck = [ "application" ];
+
+  meta = with lib; {
+    description = "A collection of modules that are useful when building python applications";
+    homepage = "https://github.com/AGProjects/python3-application";
+    license = licenses.lgpl21Plus;
+    maintainers = with maintainers; [ chanley ];
+    longDescription = ''
+      This package is a collection of modules that are useful when building python applications. Their purpose is to eliminate the need to divert resources into implementing the small tasks that every application needs to do in order to run successfully and focus instead on the application logic itself.
+      The modules that the application package provides are:
+        1. process - UNIX process and signal management.
+        2. python - python utility classes and functions.
+        3. configuration - a simple interface to handle configuration files.
+        4. log - an extensible system logger for console and syslog.
+        5. debug - memory troubleshooting and execution timing.
+        6. system - interaction with the underlying operating system.
+        7. notification - an application wide notification system.
+        8. version - manage version numbers for applications and packages.
+    '';
+  };
+}
diff --git a/pkgs/applications/networking/instant-messengers/blink/python3-eventlib.nix b/pkgs/applications/networking/instant-messengers/blink/python3-eventlib.nix
new file mode 100644
index 000000000000..7fb2046499ab
--- /dev/null
+++ b/pkgs/applications/networking/instant-messengers/blink/python3-eventlib.nix
@@ -0,0 +1,34 @@
+{ lib, fetchFromGitHub, buildPythonPackage, isPy3k, zope_interface, twisted, greenlet, ... }:
+
+buildPythonPackage rec {
+  pname = "python3-eventlib";
+  version = "0.3.0";
+
+  src = fetchFromGitHub {
+    owner = "AGProjects";
+    repo = "python3-eventlib";
+    rev = "${version}";
+    sha256 = "sha256-LFW3rCGa7A8tk6SjgYgjkLQ+72GE2WN8wG+XkXYTAoQ=";
+  };
+
+  propagatedBuildInputs = [ zope_interface twisted greenlet ];
+
+  disabled = !isPy3k;
+
+  dontUseSetuptoolsCheck = true;
+
+  pythonImportsCheck = [ "eventlib" ];
+
+  meta = with lib; {
+    description = "A networking library written in Python";
+    homepage = "https://github.com/AGProjects/python3-eventlib";
+    license = licenses.lgpl21Plus;
+    maintainers = with maintainers; [ chanley ];
+    longDescription = ''
+      Eventlib is a networking library written in Python. It achieves high
+      scalability by using non-blocking I/O while at the same time retaining
+      high programmer usability by using coroutines to make the non-blocking io
+      operations appear blocking at the source code level.
+    '';
+  };
+}
diff --git a/pkgs/applications/networking/instant-messengers/blink/python3-gnutls.nix b/pkgs/applications/networking/instant-messengers/blink/python3-gnutls.nix
new file mode 100644
index 000000000000..4e166cac43af
--- /dev/null
+++ b/pkgs/applications/networking/instant-messengers/blink/python3-gnutls.nix
@@ -0,0 +1,52 @@
+{ lib, fetchFromGitHub, buildPythonPackage, isPy3k, gnutls, twisted, pyopenssl
+, service-identity, ... }:
+
+buildPythonPackage rec {
+  pname = "python3-gnutls";
+  version = "3.1.9";
+
+  src = fetchFromGitHub {
+    owner = "AGProjects";
+    repo = "python3-gnutls";
+    rev = "324b78f7cd3d9fe58c89c7f0b2bf94199bd6a6e5";
+    sha256 = "sha256-18T8bAHlNERHobsspUFvSC6ulN55nrFFb5aqNwU8T00=";
+  };
+
+  disabled = !isPy3k;
+
+  propagatedBuildInputs = [ twisted pyopenssl service-identity ];
+
+  buildInputs = [ ];
+
+  patches = [ ./libgnutls-path.patch ];
+  postPatch = ''
+    sed -i 's|@gnutlslib@|'"${gnutls.out}/lib"'|g' gnutls/library/__init__.py
+  '';
+
+  pythonImportsCheck = [ "gnutls" ];
+
+  meta = with lib; {
+    description = "Python wrapper for the GnuTLS library";
+    homepage = "https://github.com/AGProjects/python3-gnutls";
+    license = licenses.lgpl21Plus;
+    maintainers = with maintainers; [ chanley ];
+    longDescription = ''
+      This package provides a high level object oriented wrapper around libgnutls,
+      as well as low level bindings to the GnuTLS types and functions via ctypes.
+      The high level wrapper hides the details of accessing the GnuTLS library via
+      ctypes behind a set of classes that encapsulate GnuTLS sessions, certificates
+      and credentials and expose them to python applications using a simple API.
+
+      The package also includes a Twisted interface that has seamless intergration
+      with Twisted, providing connectTLS and listenTLS methods on the Twisted
+      reactor once imported (the methods are automatically attached to the reactor
+      by simply importing the GnuTLS Twisted interface module).
+
+      The high level wrapper is written using the GnuTLS library bindings that are
+      made available via ctypes. This makes the wrapper very powerful and flexible
+      as it has direct access to all the GnuTLS internals and is also very easy to
+      extend without any need to write C code or recompile anything.
+
+    '';
+  };
+}
diff --git a/pkgs/applications/networking/instant-messengers/blink/python3-msrplib.nix b/pkgs/applications/networking/instant-messengers/blink/python3-msrplib.nix
new file mode 100644
index 000000000000..608137682522
--- /dev/null
+++ b/pkgs/applications/networking/instant-messengers/blink/python3-msrplib.nix
@@ -0,0 +1,48 @@
+{ lib, fetchFromGitHub, buildPythonPackage, isPy3k, application, ag-gnutls, eventlib
+, twisted, zope_interface, ... }:
+
+buildPythonPackage rec {
+  pname = "python3-msrplib";
+  version = "0.21.1";
+
+  src = fetchFromGitHub {
+    owner = "AGProjects";
+    repo = "python3-msrplib";
+    rev = "5bd069620d436d5a65e1c369e43cc6b88857fb9e";
+    sha256 = "sha256-z0gF/oQW/h3qiCL1cFWBPK7JYzLCNAD7/dg7HfY4rig=";
+  };
+
+  disabled = !isPy3k;
+
+  propagatedBuildInputs = [ application ag-gnutls eventlib twisted zope_interface ];
+
+  buildInputs = [ ];
+
+  meta = with lib; {
+    description = "Message Session Relay Protocol (MSRP)";
+    homepage = "https://github.com/AGProjects/python3-msrplib";
+    license = licenses.lgpl21Plus;
+    maintainers = with maintainers; [ chanley ];
+    longDescription = ''
+      Message Session Relay Protocol (MSRP) is a protocol for transmitting a
+      series of related instant messages in the context of a session. Message
+      sessions are treated like any other media stream when set up via a
+      rendezvous or session creation protocol such as the Session Initiation
+      Protocol (SIP).
+
+      A series of related instant messages between two or more parties can be
+      viewed as part of a "message session", that is, a conversational exchange of
+      messages with a definite beginning and end. This is in contrast to
+      individual messages each sent independently. Messaging schemes that track
+      only individual messages can be described as "page-mode" messaging, whereas
+      messaging that is part of a "session" with a definite start and end is
+      called "session-mode" messaging.
+
+      Page-mode messaging is enabled in SIP via the SIP MESSAGE method, as defined
+      in RFC 3428. Session-mode messaging has a number of benefits over page-mode
+      messaging, however, such as explicit rendezvous, tighter integration with
+      other media-types, direct client-to-client operation, and brokered privacy
+      and security.
+    '';
+  };
+}
diff --git a/pkgs/applications/networking/instant-messengers/blink/python3-otr-dep-name.patch b/pkgs/applications/networking/instant-messengers/blink/python3-otr-dep-name.patch
new file mode 100644
index 000000000000..2972588a8694
--- /dev/null
+++ b/pkgs/applications/networking/instant-messengers/blink/python3-otr-dep-name.patch
@@ -0,0 +1,12 @@
+diff --git a/setup.py b/setup.py
+index 040c619..2f2f759 100755
+--- a/setup.py
++++ b/setup.py
+@@ -31,6 +31,6 @@ setup(
+ 
+     packages=['otr'],
+     provides=['otr'],
+-    install_requires=['gmpy2', 'zope.interface', 'application', 'cryptography']
++    install_requires=['gmpy2', 'zope.interface', 'python3-application', 'cryptography']
+ )
+ 
diff --git a/pkgs/applications/networking/instant-messengers/blink/python3-otr.nix b/pkgs/applications/networking/instant-messengers/blink/python3-otr.nix
new file mode 100644
index 000000000000..7878e35ba790
--- /dev/null
+++ b/pkgs/applications/networking/instant-messengers/blink/python3-otr.nix
@@ -0,0 +1,51 @@
+{ lib, fetchFromGitHub, buildPythonPackage, isPy3k, zope_interface, application, cryptography,  gmpy2, ... }:
+
+buildPythonPackage rec {
+  pname = "python3-otr";
+  version = "2.0.1";
+
+  src = fetchFromGitHub {
+    owner = "AGProjects";
+    repo = "python3-otr";
+    rev = "${version}";
+    sha256 = "sha256-XsJQIRZj04TkoWIddOc0evXwNFP/IYF/z/nO7mC0aVY=";
+  };
+
+  disabled = !isPy3k;
+
+  propagatedBuildInputs = [ application zope_interface cryptography gmpy2 ];
+
+  patches = [ ./python3-otr-dep-name.patch ]; # remove if upstream PR accepted
+
+  dontUseSetuptoolsCheck = true; # some tests fail with "TypeError: can't concat str to bytes"
+
+  pythonImportsCheck = [ "otr" ];
+
+  meta = with lib; {
+    description = "Off-The-Record Messaging protocol implemented in pure python";
+    homepage = "https://github.com/AGProjects/python3-otr";
+    license = licenses.lgpl21Plus;
+    maintainers = with maintainers; [ chanley ];
+    longDescription = ''
+      Off-The-Record Messaging (OTR) is a cryptographic protocol that provides
+      encryption for instant messaging conversations. OTR uses a combination of
+      AES symmetric-key algorithm with 128 bits key length, the Diffie-Hellman
+      key exchange with 1536 bits group size, and the SHA-1/SHA-256 hash functions.
+
+      Features of the OTR protocol:
+
+      1. End-to-end encryption: No one else can read your messages.
+      2. Authentication: The correspondent's identity can be verified.
+      3. Deniability: The messages you send do not have digital signatures that can
+         be checked by a third party. Anyone can forge messages after a conversation
+         to make them look like they came from you, however during the conversation
+         your correspondent is assured that the messages he sees coming from you are
+         authentic and unmodified.
+      4. Perfect forward secrecy: If you lose control of your private keys, you are
+         assured that no previous conversation is compromised.
+
+      This package implements the version 2 and 3 of the OTR protocol.
+      For more details see https://otr.cypherpunks.ca/
+    '';
+  };
+}
diff --git a/pkgs/applications/networking/instant-messengers/blink/python3-sipsimple.nix b/pkgs/applications/networking/instant-messengers/blink/python3-sipsimple.nix
new file mode 100644
index 000000000000..3ee39f0bbdee
--- /dev/null
+++ b/pkgs/applications/networking/instant-messengers/blink/python3-sipsimple.nix
@@ -0,0 +1,129 @@
+{ lib, fetchFromGitHub, buildPythonPackage, isPy3k, twisted, cython, openssl
+, ffmpeg, sqlite, libv4l, libopus, alsaLib, opencore-amr, pkg-config, application
+, eventlib, ag-gnutls, otr, msrplib, xcaplib, dateutil, dns, gevent, lxml, x264
+, libvpx, iana-etc, libredirect, ... }:
+let
+  pjsip-src = fetchFromGitHub {
+    owner = "pjsip";
+    repo = "pjproject";
+    rev = "2.10";
+    sha256 = "sha256-4BOHrlCqLsjydRv1Ck91FcFSWWklDjDRKQgx/i6LdKo=";
+  };
+  zrtpcpp-src = fetchFromGitHub {
+    owner = "wernerd";
+    repo = "ZRTPCPP";
+    rev = "6b3cd8e6783642292bad0c21e3e5e5ce45ff3e03";
+    sha256 = "sha256-kJlGPVA+yfn7fuRjXU0p234VcZBAf1MU4gRKuPotfog=";
+  };
+in buildPythonPackage rec {
+  pname = "python3-sipsimple";
+  version = "5.2.6";
+
+  src =
+    fetchFromGitHub {
+      name = pname;
+      owner = "AGProjects";
+      repo = "python3-sipsimple";
+      rev = "8271220956f7d76ed467398329530efa4546666a";
+      sha256 = "sha256-eDCJHb4RphsykDpt5rCjz/GijfhbBLMLwRUhD4hRc5I=";
+    };
+
+  prePatch = ''
+    pushd deps
+    cp -r ${pjsip-src} ./pjproject-2.10 --no-preserve mode
+    cp -r ./pjproject-2.10 ./pjsip
+
+    mkdir ./pjsip/third_party/zsrtp
+    cp -r zsrtp/include ./pjsip/third_party/zsrtp/
+    cp -r zsrtp/srtp    ./pjsip/third_party/zsrtp/
+    cp -r zsrtp/build   ./pjsip/third_party/build/zsrtp
+
+    cp -r ${zrtpcpp-src} ./ZRTPCPP --no-preserve mode
+    mkdir ./pjsip/third_party/zsrtp/zrtp
+    cp -r ZRTPCPP/bnlib \
+          ZRTPCPP/common \
+          ZRTPCPP/cryptcommon \
+          ZRTPCPP/srtp \
+          ZRTPCPP/zrtp \
+          ZRTPCPP/COPYING \
+          ZRTPCPP/README.md ./pjsip/third_party/zsrtp/zrtp/
+  '';
+
+  patches =
+    let patchDir = "${src}/deps/patches/";
+        patchBaseNames = builtins.attrNames (builtins.readDir patchDir);
+    in  map (bn: patchDir + bn) patchBaseNames;
+
+  patchFlags = "-p0";
+
+  postPatch = ''
+    popd
+  '';
+
+  preConfigure = ''
+    chmod +x deps/pjsip/configure
+    chmod +x deps/pjsip/aconfigure
+    export LD=$CC
+  '';
+
+  propagatedBuildInputs = [
+    application
+    dateutil
+    dns
+    eventlib
+    gevent
+    ag-gnutls
+    lxml
+    msrplib
+    otr
+    twisted
+    xcaplib
+  ];
+
+  nativeBuildInputs = [
+    cython
+    pkg-config
+  ];
+
+  buildInputs = [
+    openssl
+    ffmpeg
+    sqlite
+    libv4l
+    libopus
+    alsaLib
+    opencore-amr
+    x264
+    libvpx
+  ];
+
+  disabled = !isPy3k;
+
+  # because a test refers to /etc/protocols
+  preCheck = ''
+    export NIX_REDIRECTS=/etc/protocols=${iana-etc}/etc/protocols \
+      LD_PRELOAD=${libredirect}/lib/libredirect.so
+  '';
+  postCheck = ''
+    unset NIX_REDIRECTS LD_PRELOAD
+  '';
+
+  pythonImportsCheck = [ "sipsimple" ];
+
+  meta = with lib; {
+    description = "Python SDK for development of SIP end-points";
+    homepage = "https://github.com/AGProjects/python3-sipsimple";
+    license = licenses.gpl3Plus;
+    maintainers = with maintainers; [ chanley ];
+    longDescription = ''
+      SIP SIMPLE client SDK is a Software Development Kit for easy development
+      of SIP end-points that support rich media like Audio, Video, Instant Messaging,
+      File Transfers, Desktop Sharing and Presence.  Other media types can be
+      easily added by using an extensible high-level API.
+
+      The software has undergone in the past years several interoperability tests
+      at SIPIT (http://www.sipit.net) and today is of industry strength quality.
+
+    '';
+  };
+}
diff --git a/pkgs/applications/networking/instant-messengers/blink/python3-xcaplib.nix b/pkgs/applications/networking/instant-messengers/blink/python3-xcaplib.nix
new file mode 100644
index 000000000000..745c1e093daa
--- /dev/null
+++ b/pkgs/applications/networking/instant-messengers/blink/python3-xcaplib.nix
@@ -0,0 +1,36 @@
+{ lib, fetchFromGitHub, buildPythonPackage, isPy3k, application, lxml, gevent, eventlib, ... }:
+
+buildPythonPackage rec {
+  pname = "python3-xcaplib";
+  version = "2.0.0";
+
+  src = fetchFromGitHub {
+    owner = "AGProjects";
+    repo = "python3-xcaplib";
+    rev = "aadeed49be31ef25cc7a4c32aa7f50fee0e79d72";
+    sha256 = "sha256-Hp23msHe6Mey3ZZOvvXJ5dGDF1n4DfoZlW8yXFY6Oaw=";
+  };
+
+  propagatedBuildInputs = [ lxml gevent eventlib application ];
+
+  disabled = !isPy3k;
+
+  meta = with lib; {
+    description = "Python XCAP client library";
+    homepage = "https://github.com/AGProjects/python3-xcaplib";
+    license = licenses.lgpl21Plus;
+    maintainers = with maintainers; [ chanley ];
+    longDescription = ''
+      XCAP protocol, defined in RFC 4825, allows a client to read, write, and
+      modify application configuration data stored in XML format on a server. XCAP
+      maps XML document sub-trees and element attributes to HTTP URIs, so that
+      these components can be directly accessed by HTTP. An XCAP server used by
+      XCAP clients to store data like presence policy in combination with a SIP
+      Presence server that supports PUBLISH/SUBSCRIBE/NOTIFY SIP methods can
+      provide a complete SIP SIMPLE solution.
+
+      The XCAP client example script provided by this package can be used to
+      manage documents on an XCAP server.
+    '';
+  };
+}
diff --git a/pkgs/applications/networking/instant-messengers/blink/pythonpath.patch b/pkgs/applications/networking/instant-messengers/blink/pythonpath.patch
deleted file mode 100644
index 0df8bc84ff30..000000000000
--- a/pkgs/applications/networking/instant-messengers/blink/pythonpath.patch
+++ /dev/null
@@ -1,49 +0,0 @@
---- blink-2.0.0/blink/resources.py	2016-03-09 14:39:07.000000000 +0100
-+++ blink-2.0.0/blink/resources-patched.py	2016-03-12 21:34:14.965476623 +0100
-@@ -1,7 +1,10 @@
-+# Copyright (C) 2010-2013 AG Projects. See LICENSE for details.
-+#
- 
- """Provide access to Blink's resources"""
- 
--import __main__
-+__all__ = ['ApplicationData', 'Resources', 'IconManager']
-+
- import imghdr
- import os
- import platform
-@@ -19,14 +22,10 @@
- from blink.util import run_in_gui_thread
- 
- 
--__all__ = ['ApplicationData', 'Resources', 'IconManager']
--
--
- class DirectoryContextManager(unicode):
-     def __enter__(self):
-         self.directory = os.getcwdu()
-         os.chdir(self)
--
-     def __exit__(self, type, value, traceback):
-         os.chdir(self.directory)
- 
-@@ -61,18 +60,7 @@
-     @classproperty
-     def directory(cls):
-         if cls._cached_directory is None:
--            try:
--                binary_directory = os.path.dirname(os.path.realpath(__main__.__file__))
--            except AttributeError:
--                if hasattr(sys, 'frozen'):
--                    application_directory = os.path.dirname(os.path.realpath(sys.executable))
--                else:
--                    application_directory = os.path.realpath('')  # executed in interactive interpreter
--            else:
--                if os.path.basename(binary_directory) == 'bin':
--                    application_directory = os.path.dirname(binary_directory)
--                else:
--                    application_directory = binary_directory
-+            application_directory = '@out@'
-             if os.path.exists(os.path.join(application_directory, 'resources', 'blink.ui')):
-                 cls._cached_directory = os.path.join(application_directory, 'resources').decode(sys.getfilesystemencoding())
-             else:
