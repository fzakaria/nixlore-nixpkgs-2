From: "Simon Bruder" <simon@sbruder.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/10] nixos/tests: add vosk test
Date: Fri, 16 Sep 2022 13:50:15 +0000
Message-ID: <191497.patch.121c44f45ee4@nixpkgs.nixlore.dev>
In-Reply-To: <191497@nixpkgs.nixlore.dev>
References: <191497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191497/commits/121c44f45ee435861b7e7c2f947b6c0dacf121f9
X-GitHub-Login: sbruder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix                |  1 +
 nixos/tests/vosk.nix                     | 26 ++++++++++++++++++++++++
 pkgs/tools/audio/vosk-server/default.nix |  6 +++++-
 3 files changed, 32 insertions(+), 1 deletion(-)
 create mode 100644 nixos/tests/vosk.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index e0121fe6b6b8..9479c15918f0 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -617,6 +617,7 @@ in {
   victoriametrics = handleTest ./victoriametrics.nix {};
   vikunja = handleTest ./vikunja.nix {};
   virtualbox = handleTestOn ["x86_64-linux"] ./virtualbox.nix {};
+  vosk = handleTest ./vosk.nix { };
   vscodium = discoverTests (import ./vscodium.nix);
   vsftpd = handleTest ./vsftpd.nix {};
   wasabibackend = handleTest ./wasabibackend.nix {};
diff --git a/nixos/tests/vosk.nix b/nixos/tests/vosk.nix
new file mode 100644
index 000000000000..1ea7b3f9a575
--- /dev/null
+++ b/nixos/tests/vosk.nix
@@ -0,0 +1,26 @@
+import ./make-test-python.nix ({ lib, pkgs, ... }: {
+  name = "vosk";
+
+  nodes.machine = {
+    services.vosk = {
+      enable = true;
+      # The test does not use one of the packaged models for two reasons:
+      #  - The large models require 8GiB+ RAM and ideally multiple CPU cores
+      #  - An update to the model could make the test assertion fail
+      model = pkgs.fetchzip {
+        url = "https://alphacephei.com/vosk/models/vosk-model-small-en-us-0.15.zip";
+        sha256 = "sha256-CIoPZ/krX+UW2w7c84W3oc1n4zc9BBS/fc8rVYUthuY=";
+        meta.license = lib.licenses.asl20;
+      };
+    };
+  };
+
+  testScript = { nodes, ... }: ''
+    machine.wait_for_open_port(2700)
+
+    machine.succeed("${pkgs.python3.withPackages (ps: [ ps.websockets ])}/bin/python ${pkgs.vosk-server.src}/websocket/test.py ${pkgs.vosk-server.src}/websocket/test16k.wav | ${pkgs.jq}/bin/jq -r 'select(.text).text' > /tmp/result")
+    machine.succeed("grep 'one zero zero zero one' /tmp/result")
+    machine.succeed("grep 'nah no to i know' /tmp/result")
+    machine.succeed("grep 'zero one eight zero three' /tmp/result")
+  '';
+})
diff --git a/pkgs/tools/audio/vosk-server/default.nix b/pkgs/tools/audio/vosk-server/default.nix
index 3104239a06e4..275fc4d59a04 100644
--- a/pkgs/tools/audio/vosk-server/default.nix
+++ b/pkgs/tools/audio/vosk-server/default.nix
@@ -1,4 +1,4 @@
-{ lib, buildPythonApplication, fetchFromGitHub, vosk }:
+{ lib, buildPythonApplication, fetchFromGitHub, vosk, nixosTests }:
 
 buildPythonApplication rec {
   pname = "vosk-server";
@@ -23,6 +23,10 @@ buildPythonApplication rec {
     runHook postInstall
   '';
 
+  passthru.tests = {
+    inherit (nixosTests) vosk;
+  };
+
   meta = with lib; {
     homepage = "https://alphacephei.com/vosk/server";
     description = "Server for highly accurate offline speech recognition using Kaldi and Vosk";
