From: =?utf-8?q?F=C3=A9lix_Baylac-Jacqu=C3=A9?= <felix@alternativebit.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixosTests.ejabberd: disabling mod_http_upload test
Date: Mon, 15 Jun 2020 10:15:29 +0000
Message-ID: <90462.patch.152d725162a7@nixpkgs.nixlore.dev>
In-Reply-To: <90462@nixpkgs.nixlore.dev>
References: <90462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90462/commits/152d725162a723f1acedca17a863d39e7cb59cb8
X-GitHub-Login: iblech
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We're adding a flag to xmpp-sendmessage to disable the mod_http_upload
check to let ejabberd use this script with its current configuration.

The current Ejabberd test config does not set up a http_upload
endpoint. Configuring such a endpoint would probably require us to
create a proper TLS setup for the test.

This is not an ideal solution, but at least it'll let us run some
basic test on Ejabberd. Ideally, we should properly setup a
http_upload endpoint in the Ejabberd test to keep it on par with the
prosody one.

We're also pointing passthru.tests to the NixOS VM test to let the
Nixpkgs CI run the test on each Ejabberd update.
---
 nixos/tests/xmpp/ejabberd.nix          |  2 +-
 nixos/tests/xmpp/xmpp-sendmessage.nix  | 15 +++++++++------
 pkgs/servers/xmpp/ejabberd/default.nix |  5 +++++
 3 files changed, 15 insertions(+), 7 deletions(-)

diff --git a/nixos/tests/xmpp/ejabberd.nix b/nixos/tests/xmpp/ejabberd.nix
index 1518aaacc8ab..189b26747974 100644
--- a/nixos/tests/xmpp/ejabberd.nix
+++ b/nixos/tests/xmpp/ejabberd.nix
@@ -6,7 +6,7 @@ import ../make-test-python.nix ({ pkgs, ... }: {
   nodes = {
     client = { nodes, pkgs, ... }: {
       environment.systemPackages = [
-        (pkgs.callPackage ./xmpp-sendmessage.nix { connectTo = nodes.server.config.networking.primaryIPAddress; })
+        (pkgs.callPackage ./xmpp-sendmessage.nix { connectTo = nodes.server.config.networking.primaryIPAddress; testUpload = false; })
       ];
     };
     server = { config, pkgs, ... }: {
diff --git a/nixos/tests/xmpp/xmpp-sendmessage.nix b/nixos/tests/xmpp/xmpp-sendmessage.nix
index 349b9c6f38e4..4c8d51596ab1 100644
--- a/nixos/tests/xmpp/xmpp-sendmessage.nix
+++ b/nixos/tests/xmpp/xmpp-sendmessage.nix
@@ -1,4 +1,4 @@
-{ writeScriptBin, writeText, python3, connectTo ? "localhost" }:
+{ lib, writeScriptBin, writeText, python3, connectTo ? "localhost", testUpload ? true }:
 let
   dummyFile = writeText "dummy-file" ''
     Dear dog,
@@ -17,6 +17,7 @@ from types import MethodType
 from slixmpp import ClientXMPP
 from slixmpp.exceptions import IqError, IqTimeout
 
+testUpload = ${if testUpload then "True" else "False"}
 
 class CthonTest(ClientXMPP):
 
@@ -33,11 +34,13 @@ class CthonTest(ClientXMPP):
         log.info('Message sent')
 
         # Test http upload (XEP_0363)
-        def timeout_callback(arg):
-            log.error("ERROR: Cannot upload file. XEP_0363 seems broken")
-            sys.exit(1)
-        url = await self['xep_0363'].upload_file("${dummyFile}",timeout=10, timeout_callback=timeout_callback)
-        log.info('Upload success!')
+        if testUpload:
+          def timeout_callback(arg):
+              log.error("ERROR: Cannot upload file. XEP_0363 seems broken")
+              sys.exit(1)
+          url = await self['xep_0363'].upload_file("${dummyFile}",timeout=10, timeout_callback=timeout_callback)
+          log.info('Upload success!')
+
         # Test MUC
         self.plugin['xep_0045'].join_muc('testMucRoom', 'cthon98', wait=True)
         log.info('MUC join success!')
diff --git a/pkgs/servers/xmpp/ejabberd/default.nix b/pkgs/servers/xmpp/ejabberd/default.nix
index 84e44d4f7d29..3ce450494d53 100644
--- a/pkgs/servers/xmpp/ejabberd/default.nix
+++ b/pkgs/servers/xmpp/ejabberd/default.nix
@@ -1,5 +1,6 @@
 { stdenv, writeScriptBin, makeWrapper, lib, fetchurl, git, cacert, libpng, libjpeg, libwebp
 , erlang, openssl, expat, libyaml, bash, gnused, gnugrep, coreutils, utillinux, procps, gd
+, nixosTests
 , flock
 , withMysql ? false
 , withPgsql ? false
@@ -110,6 +111,10 @@ in stdenv.mkDerivation rec {
     wrapProgram $out/lib/eimp-*/priv/bin/eimp --prefix LD_LIBRARY_PATH : "${stdenv.lib.makeLibraryPath [ libpng libjpeg libwebp ]}"
   '';
 
+  passthru.tests = {
+    main = nixosTests.ejabberd;
+  };
+
   meta = with stdenv.lib; {
     description = "Open-source XMPP application server written in Erlang";
     license = licenses.gpl2;
