From: "Alexander Sieg" <alexander.sieg@cyberus-technology.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] clickgen: fix build after update to 2.1.3
Date: Wed, 18 Jan 2023 12:02:11 +0000
Message-ID: <211379.patch.ea6000478565@nixpkgs.nixlore.dev>
In-Reply-To: <211379@nixpkgs.nixlore.dev>
References: <211379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211379/commits/ea6000478565b04ff4b70c2f0b28eb66cace729b
X-GitHub-Login: xanderio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/clickgen/default.nix         | 17 +++--------------
 1 file changed, 3 insertions(+), 14 deletions(-)

diff --git a/pkgs/development/python-modules/clickgen/default.nix b/pkgs/development/python-modules/clickgen/default.nix
index 5b8d7728c84f..f4983aea0251 100644
--- a/pkgs/development/python-modules/clickgen/default.nix
+++ b/pkgs/development/python-modules/clickgen/default.nix
@@ -4,9 +4,8 @@
 , pythonOlder
 , fetchFromGitHub
 , pillow
-, libX11
-, libXcursor
-, libpng
+, toml
+, numpy
 , python
 , pytestCheckHook
 }:
@@ -25,21 +24,11 @@ buildPythonPackage rec {
     sha256 = "sha256-qDaSfIeKCbyl3C2iKz9DYQc1oNwTe5xDlGg/yYhakSw=";
   };
 
-  buildInputs = [ libXcursor libX11 libpng ];
-
-  propagatedBuildInputs = [ pillow ];
+  propagatedBuildInputs = [ pillow toml numpy ];
 
   checkInputs = [ pytestCheckHook ];
 
-  postBuild = ''
-    # Needs to build xcursorgen.so
-    cd src/xcursorgen
-    make
-    cd ../..
-  '';
-
   postInstall = ''
-    install -m644 src/xcursorgen/xcursorgen.so $out/${python.sitePackages}/clickgen/xcursorgen.so
     # Copying scripts directory needed by clickgen script at $out/bin/
     cp -R src/clickgen/scripts $out/${python.sitePackages}/clickgen/scripts
   '';
