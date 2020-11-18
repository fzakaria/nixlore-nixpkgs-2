From: "Charles Duffy" <charles@dyfis.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] curaLulzbot: 3.6.21 -> 3.6.23
Date: Wed, 18 Nov 2020 20:32:36 +0000
Message-ID: <104205.patch.27a3822d65c3@nixpkgs.nixlore.dev>
In-Reply-To: <104205@nixpkgs.nixlore.dev>
References: <104205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104205/commits/27a3822d65c34850f7794a14a3b3996aa7b31ff8
X-GitHub-Login: charles-dyfis-net
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../misc/cura/lulzbot/curaengine.nix          | 12 ++++----
 .../misc/cura/lulzbot/default.nix             | 28 +++++++++++--------
 .../misc/cura/lulzbot/libarcus.nix            | 14 ++++++----
 .../misc/cura/lulzbot/libsavitar.nix          | 14 ++++++----
 .../misc/cura/lulzbot/uranium.nix             | 14 ++++++----
 5 files changed, 47 insertions(+), 35 deletions(-)

diff --git a/pkgs/applications/misc/cura/lulzbot/curaengine.nix b/pkgs/applications/misc/cura/lulzbot/curaengine.nix
index 5d1df20e224b..d6605eea5102 100644
--- a/pkgs/applications/misc/cura/lulzbot/curaengine.nix
+++ b/pkgs/applications/misc/cura/lulzbot/curaengine.nix
@@ -1,12 +1,14 @@
-{ lib, gcc8Stdenv, callPackage, fetchgit, fetchpatch, cmake, libarcusLulzbot, stb, protobuf }:
+{ lib, gcc8Stdenv, callPackage, fetchFromGitLab, fetchpatch, cmake, libarcusLulzbot, stb, protobuf }:
 
 gcc8Stdenv.mkDerivation rec {
   pname = "curaengine-lulzBot";
   version = "3.6.21";
 
-  src = fetchgit {
-    url = "https://code.alephobjects.com/source/curaengine-lulzbot.git";
-    rev = "ec6a1a0f0aa387ef97e5c106633cf8d7fb9cd00d";
+  src = fetchFromGitLab {
+    group = "lulzbot3d";
+    owner = "cura-le";
+    repo = "cura-engine-le";
+    rev = "v${version}";
     sha256 = "0wdkvg1hmqp1gaym804lw09x4ngf5ffasd861jhflpy7djbmkfn8";
   };
 
@@ -19,7 +21,7 @@ gcc8Stdenv.mkDerivation rec {
 
   meta = with lib; {
     description = "A powerful, fast and robust engine for processing 3D models into 3D printing instruction";
-    homepage = "https://code.alephobjects.com/source/curaengine-lulzbot/";
+    homepage = "https://gitlab.com/lulzbot3d/cura-le/cura-engine-le";
     license = licenses.agpl3;
     platforms = platforms.linux;
     maintainers = with maintainers; [ chaduffy ];
diff --git a/pkgs/applications/misc/cura/lulzbot/default.nix b/pkgs/applications/misc/cura/lulzbot/default.nix
index dc78a099ae0b..e6d086f52db1 100644
--- a/pkgs/applications/misc/cura/lulzbot/default.nix
+++ b/pkgs/applications/misc/cura/lulzbot/default.nix
@@ -1,12 +1,14 @@
-{ lib, mkDerivation, wrapQtAppsHook, callPackage, fetchgit, cmake, jq, python36, qtbase, qtquickcontrols2 }:
+{ lib, mkDerivation, wrapQtAppsHook, callPackage, fetchFromGitLab, cmake, jq, python36, qtbase, qtquickcontrols2 }:
 
 let
   # admittedly, we're using (printer firmware) blobs when we could compile them ourselves.
-  curaBinaryDataVersion = "3.6.21"; # Marlin v2.0.0.174 for Bio, v2.0.0.144 for others.
-  curaBinaryData = fetchgit {
-    url = "https://code.alephobjects.com/diffusion/CBD/cura-binary-data.git";
-    rev = "5c75d0f6c10d8b7a903e2072a48cd1f08059509e";
-    sha256 = "1qdsj6rczwzdwzyr7nz7fnypbphckjrnwl8c9dr6izsxyzs465c4";
+  curaBinaryDataVersion = "3.6.23";
+  curaBinaryData = fetchFromGitLab {
+    group = "lulzbot3d";
+    owner = "cura-le";
+    repo = "cura-binary-data";
+    rev = "${curaBinaryDataVersion}";
+    sha256 = "188976fmzsvpvqfhriyws0g986zym9r7m2ismswiw2q6acj8r2nf";
   };
 
   libarcusLulzbot = callPackage ./libarcus.nix {
@@ -27,12 +29,14 @@ let
 in
 mkDerivation rec {
   pname = "cura-lulzbot";
-  version = "3.6.21";
+  version = "3.6.23";
 
-  src = fetchgit {
-    url = "https://code.alephobjects.com/source/cura-lulzbot.git";
-    rev = "7faeb18604c83004846a02c60cb240708db0034f";
-    sha256 = "10q38s8c8x6xkh1vns4p3iqa5y267vrjh5vq8h55mg1q5001scyq";
+  src = fetchFromGitLab {
+    group = "lulzbot3d";
+    owner = "cura-le";
+    repo = "cura-lulzbot";
+    rev = version;
+    sha256 = "1nq2jjjky5l5r16vcb1l49zsvqhkaq23dh4ghwdss88cpay8c9fk";
   };
 
   buildInputs = [ qtbase qtquickcontrols2 ];
@@ -74,7 +78,7 @@ mkDerivation rec {
 
   meta = with lib; {
     description = "3D printer / slicing GUI built on top of the Uranium framework";
-    homepage = "https://code.alephobjects.com/diffusion/CURA/";
+    homepage = "https://gitlab.com/lulzbot3d/cura-le/cura-lulzbot";
     license = licenses.agpl3;  # a partial relicense to LGPL has happened, but not certain that all AGPL bits are expunged
     platforms = platforms.linux;
     maintainers = with maintainers; [ chaduffy ];
diff --git a/pkgs/applications/misc/cura/lulzbot/libarcus.nix b/pkgs/applications/misc/cura/lulzbot/libarcus.nix
index 7b1dbf4d85ef..08387dd58856 100644
--- a/pkgs/applications/misc/cura/lulzbot/libarcus.nix
+++ b/pkgs/applications/misc/cura/lulzbot/libarcus.nix
@@ -1,13 +1,15 @@
-{ lib, buildPythonPackage, fetchgit, fetchurl, cmake, sip, protobuf, pythonOlder }:
+{ lib, buildPythonPackage, fetchFromGitLab, fetchurl, cmake, sip, protobuf, pythonOlder }:
 
-buildPythonPackage {
+buildPythonPackage rec {
   pname = "libarcus";
   version = "3.6.21";
   format = "other";
 
-  src = fetchgit {
-    url = "https://code.alephobjects.com/source/arcus.git";
-    rev = "aeda02d7727f45b657afb72cef203283fbf09325";
+  src = fetchFromGitLab {
+    group = "lulzbot3d";
+    owner = "cura-le";
+    repo = "libarcus";
+    rev = "v${version}";
     sha256 = "1ak0d4k745sx7paic27was3s4987z9h3czscjs21hxbi6qy83g99";
   };
 
@@ -24,7 +26,7 @@ buildPythonPackage {
 
   meta = with lib; {
     description = "Communication library between internal components for Ultimaker software";
-    homepage = "https://code.alephobjects.com/source/arcus/";
+    homepage = "https://gitlab.com/lulzbot3d/cura-le/libarcus";
     license = licenses.lgpl3Plus;
     platforms = platforms.linux;
     maintainers = with maintainers; [ chaduffy ];
diff --git a/pkgs/applications/misc/cura/lulzbot/libsavitar.nix b/pkgs/applications/misc/cura/lulzbot/libsavitar.nix
index f12059e6317b..743a8b5ba8fb 100644
--- a/pkgs/applications/misc/cura/lulzbot/libsavitar.nix
+++ b/pkgs/applications/misc/cura/lulzbot/libsavitar.nix
@@ -1,14 +1,16 @@
-{ lib, buildPythonPackage, pythonOlder, fetchgit, cmake, sip }:
+{ lib, buildPythonPackage, pythonOlder, fetchFromGitLab, cmake, sip }:
 
-buildPythonPackage {
+buildPythonPackage rec {
   pname = "libsavitar-lulzbot";
   name = "libsavitar-lulzbot";
   version = "3.6.21";
   format = "other";
 
-  src = fetchgit {
-    url = "https://code.alephobjects.com/source/savitar.git";
-    rev = "ee8ada42c55f54727ce4d275c294ba426d3d8234";
+  src = fetchFromGitLab {
+    group = "lulzbot3d";
+    owner = "cura-le";
+    repo = "libsavitar";
+    rev = "v${version}";
     sha256 = "1wm5ii3cmni8dk3c65kw4wglpypkdsfpgd480d3hc1r5bqpq0d6j";
   };
 
@@ -25,7 +27,7 @@ buildPythonPackage {
 
   meta = with lib; {
     description = "C++ implementation of 3mf loading with SIP python bindings";
-    homepage = "https://github.com/Ultimaker/libSavitar";
+    homepage = "https://gitlab.com/lulzbot3d/cura-le/libsavitar";
     license = licenses.lgpl3Plus;
     platforms = platforms.unix;
     maintainers = with maintainers; [ chaduffy ];
diff --git a/pkgs/applications/misc/cura/lulzbot/uranium.nix b/pkgs/applications/misc/cura/lulzbot/uranium.nix
index e8e9a7ed7987..cba9bb66b634 100644
--- a/pkgs/applications/misc/cura/lulzbot/uranium.nix
+++ b/pkgs/applications/misc/cura/lulzbot/uranium.nix
@@ -1,15 +1,17 @@
-{ lib, callPackage, fetchurl, fetchgit, buildPythonPackage, fetchFromGitHub, python36, cmake
+{ lib, callPackage, fetchurl, fetchFromGitLab, buildPythonPackage, fetchFromGitHub, python36, cmake
 , pyqt5, numpy, scipy_1_4, shapely, libarcusLulzbot, doxygen, gettext, pythonOlder }:
 
-buildPythonPackage {
+buildPythonPackage rec {
   version = "3.6.21";
   pname = "uranium";
   name = "uraniumLulzbot";
   format = "other";
 
-  src = fetchgit {
-    url = "https://code.alephobjects.com/diffusion/U/uranium.git";
-    rev = "54d911edd2551c5875c554928896122835a0dd6c";
+  src = fetchFromGitLab {
+    group = "lulzbot3d";
+    owner = "cura-le";
+    repo = "Uranium";
+    rev = "v${version}";
     sha256 = "04bym3vwikaxw8ab0mymv9sc9n8i7yw5kfsv99ic811g9lzz3j1i";
   };
 
@@ -29,7 +31,7 @@ buildPythonPackage {
 
   meta = with lib; {
     description = "A Python framework for building Desktop applications";
-    homepage = "https://code.alephobjects.com/diffusion/U/";
+    homepage = "https://gitlab.com/lulzbot3d/cura-le/uranium";
     license = licenses.lgpl3Plus;
     platforms = platforms.linux;
     maintainers = with maintainers; [ chaduffy ];
