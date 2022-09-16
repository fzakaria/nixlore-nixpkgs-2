From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] python3Packages.into-dbus-python: add pythonImportsCheck
Date: Fri, 16 Sep 2022 14:30:09 +0000
Message-ID: <191501.patch.5d5be01eb279@nixpkgs.nixlore.dev>
In-Reply-To: <191501@nixpkgs.nixlore.dev>
References: <191501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191501/commits/5d5be01eb27972f070a513c0131b779500c4569b
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/into-dbus-python/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/into-dbus-python/default.nix b/pkgs/development/python-modules/into-dbus-python/default.nix
index 1d893cd69692..5ef92cf216a5 100644
--- a/pkgs/development/python-modules/into-dbus-python/default.nix
+++ b/pkgs/development/python-modules/into-dbus-python/default.nix
@@ -23,12 +23,15 @@ buildPythonPackage rec {
     dbus-signature-pyparsing
     dbus-python
   ];
+
   checkInputs = [
     pytestCheckHook
     hypothesis
     hs-dbus-signature
   ];
 
+  pythonImportsCheck = [ "into_dbus_python" ];
+
   meta = with lib; {
     description = "A transformer to dbus-python types";
     homepage = "https://github.com/stratis-storage/into-dbus-python";
