From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 057/100] python3Packages.imageio-ffmpeg: fix pythonImportsCheckPhase
Date: Wed, 27 Sep 2023 00:05:06 +0000
Message-ID: <257527.patch.8ea92fa2c882@nixpkgs.nixlore.dev>
In-Reply-To: <257527@nixpkgs.nixlore.dev>
References: <257527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257527/commits/8ea92fa2c882952789a917a70f85df744d9abe32
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/imageio-ffmpeg/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/imageio-ffmpeg/default.nix b/pkgs/development/python-modules/imageio-ffmpeg/default.nix
index cdffa669edcf..f2ede3c0c122 100644
--- a/pkgs/development/python-modules/imageio-ffmpeg/default.nix
+++ b/pkgs/development/python-modules/imageio-ffmpeg/default.nix
@@ -4,6 +4,7 @@
 , substituteAll
 , ffmpeg_4
 , python
+, setuptools
 }:
 
 buildPythonPackage rec {
@@ -28,6 +29,10 @@ buildPythonPackage rec {
     sed -i '/setup_requires=\["pip>19"\]/d' setup.py
   '';
 
+  propagatedBuildInputs = [
+    setuptools # needed for 'pkg_resources'
+  ];
+
   checkPhase = ''
     runHook preCheck
 
