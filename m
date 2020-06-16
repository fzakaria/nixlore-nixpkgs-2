From: "Jonathan Ringer" <jonringer117@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/27] pythonPackages.av: disable for python2
Date: Tue, 16 Jun 2020 20:05:20 +0000
Message-ID: <90636.patch.8db288ee06a0@nixpkgs.nixlore.dev>
In-Reply-To: <90636@nixpkgs.nixlore.dev>
References: <90636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90636/commits/8db288ee06a05688fbe6d1a8ff55e03e5e1e40a7
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Uses shlex commands which aren't present in python2
```
      from shlex import quote
  ImportError: cannot import name quote
```
---
 pkgs/development/python-modules/av/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/av/default.nix b/pkgs/development/python-modules/av/default.nix
index 123a53d5cf3a..3a2fcc04d046 100644
--- a/pkgs/development/python-modules/av/default.nix
+++ b/pkgs/development/python-modules/av/default.nix
@@ -1,6 +1,7 @@
 { lib
 , buildPythonPackage
 , fetchPypi
+, isPy27
 , numpy
 , ffmpeg_4
 , pkgconfig
@@ -9,6 +10,7 @@
 buildPythonPackage rec {
   pname = "av";
   version = "8.0.2";
+  disabled = isPy27; # setup.py no longer compatible
 
   src = fetchPypi {
     inherit pname version;
