From: "Andrew Childs" <lorne@cons.org.nz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.ipython: disable failing clipboard test on darwin
Date: Mon, 21 Feb 2022 11:46:10 +0000
Message-ID: <161216.patch.8052b82ae99c@nixpkgs.nixlore.dev>
In-Reply-To: <161216@nixpkgs.nixlore.dev>
References: <161216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161216/commits/8052b82ae99cea6c3ad37f37f11ef1b99510e4e1
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #160133
---
 pkgs/development/python-modules/ipython/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/ipython/default.nix b/pkgs/development/python-modules/ipython/default.nix
index cee9868cfacb..ad5678d1fd98 100644
--- a/pkgs/development/python-modules/ipython/default.nix
+++ b/pkgs/development/python-modules/ipython/default.nix
@@ -76,6 +76,10 @@ buildPythonPackage rec {
     testpath
   ];
 
+  disabledTests = lib.optionals stdenv.isDarwin [
+    "test_clipboard_get" # uses pbpaste
+  ];
+
   meta = with lib; {
     description = "IPython: Productive Interactive Computing";
     homepage = "http://ipython.org/";
