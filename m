From: "lucasew" <lucas59356@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.pysimplegui: mark broken on darwin
Date: Thu, 11 May 2023 00:43:45 +0000
Message-ID: <231194.patch.ce7865bd4b01@nixpkgs.nixlore.dev>
In-Reply-To: <231194@nixpkgs.nixlore.dev>
References: <231194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231194/commits/ce7865bd4b0121b6dfe7a68f933abbe081a8025e
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: lucasew <lucas59356@gmail.com>
---
 pkgs/development/python-modules/pysimplegui/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/pysimplegui/default.nix b/pkgs/development/python-modules/pysimplegui/default.nix
index 827c3ececf5e..b38fae591068 100644
--- a/pkgs/development/python-modules/pysimplegui/default.nix
+++ b/pkgs/development/python-modules/pysimplegui/default.nix
@@ -3,6 +3,7 @@
 , fetchPypi
 , tkinter
 , pythonOlder
+, stdenv
 }:
 
 buildPythonPackage rec {
@@ -30,6 +31,7 @@ buildPythonPackage rec {
     description = "Python GUIs for Humans";
     homepage = "https://github.com/PySimpleGUI/PySimpleGUI";
     license = licenses.lgpl3Plus;
+    broken = stdenv.isDarwin; # build is broken on darwin
     maintainers = with maintainers; [ lucasew ];
   };
 }
