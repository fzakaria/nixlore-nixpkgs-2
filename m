From: "Brian Leung" <leungbk@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python-modules/pyahocorasick: allow support for byte strings
Date: Wed, 14 Sep 2022 06:33:10 +0000
Message-ID: <191154.patch.8e0efbdfe91f@nixpkgs.nixlore.dev>
In-Reply-To: <191154@nixpkgs.nixlore.dev>
References: <191154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191154/commits/8e0efbdfe91f8d67a902931cccd9cf5a6d628a85
X-GitHub-Login: leungbk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyahocorasick/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/pyahocorasick/default.nix b/pkgs/development/python-modules/pyahocorasick/default.nix
index fd2c6de2c25c..b28d05f568dc 100644
--- a/pkgs/development/python-modules/pyahocorasick/default.nix
+++ b/pkgs/development/python-modules/pyahocorasick/default.nix
@@ -4,6 +4,7 @@
 , fetchpatch
 , pytestCheckHook
 , pythonOlder
+, buildAsUnicode ? true
 }:
 
 buildPythonPackage rec {
@@ -20,6 +21,10 @@ buildPythonPackage rec {
     hash = "sha256-APpL99kOwzIQjePvRDeJ0FDm1kjBi6083JMKuBqtaRk=";
   };
 
+  preBuild = lib.optionalString (!buildAsUnicode) ''
+    export AHOCORASICK_BYTES=1
+  '';
+
   checkInputs = [
     pytestCheckHook
   ];
