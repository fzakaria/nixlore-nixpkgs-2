From: "Christian Albrecht" <christian.albrecht@mayflower.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] Remove all __pycache__ dirs for a deterministic build
Date: Fri, 22 May 2020 16:09:40 +0000
Message-ID: <88613.patch.4d3b041672ee@nixpkgs.nixlore.dev>
In-Reply-To: <88613@nixpkgs.nixlore.dev>
References: <88613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88613/commits/4d3b041672ee36d0731537ebefb8748f8d4e64b4
X-GitHub-Login: calbrecht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Undo this once https://github.com/NixOS/nixpkgs/issues/81441 is solved.
---
 pkgs/development/python-modules/virtualenv/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/python-modules/virtualenv/default.nix b/pkgs/development/python-modules/virtualenv/default.nix
index c73d1339c72d..61c60a15db37 100644
--- a/pkgs/development/python-modules/virtualenv/default.nix
+++ b/pkgs/development/python-modules/virtualenv/default.nix
@@ -42,6 +42,13 @@ buildPythonPackage rec {
     importlib-metadata
   ];
 
+  # TODO: remove this once https://github.com/NixOS/nixpkgs/issues/81441 is solved
+  postCheck = ''
+    for pycache in $(find $out -name __pycache__) ; do
+      rm -fr ''${pycache}
+    done
+  '';
+
   meta = {
     description = "A tool to create isolated Python environments";
     homepage = "http://www.virtualenv.org";
