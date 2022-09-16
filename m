From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] python3Packages.dbus-python-client-gen: add pythonImportsCheck
Date: Fri, 16 Sep 2022 14:30:10 +0000
Message-ID: <191501.patch.207e9aa1b38f@nixpkgs.nixlore.dev>
In-Reply-To: <191501@nixpkgs.nixlore.dev>
References: <191501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191501/commits/207e9aa1b38f8d7d71bd2a451d689448ba09273e
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/dbus-python-client-gen/default.nix          | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/dbus-python-client-gen/default.nix b/pkgs/development/python-modules/dbus-python-client-gen/default.nix
index 100144c152e4..02b973d145ce 100644
--- a/pkgs/development/python-modules/dbus-python-client-gen/default.nix
+++ b/pkgs/development/python-modules/dbus-python-client-gen/default.nix
@@ -21,10 +21,13 @@ buildPythonPackage rec {
     into-dbus-python
     dbus-python
   ];
+
   checkInputs = [
     pytestCheckHook
   ];
 
+  pythonImportsCheck = [ "dbus_python_client_gen" ];
+
   meta = with lib; {
     description = "A Python library for generating dbus-python client code";
     homepage = "https://github.com/stratis-storage/dbus-python-client-gen";
