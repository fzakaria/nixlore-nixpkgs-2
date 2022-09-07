From: "Dmitry Bogatov" <serenity@kaction.cc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] twtxt: add patches to fix compatibility with new aiohttp and click
Date: Wed, 07 Sep 2022 01:09:55 +0000
Message-ID: <190080.patch.b4c582b78f63@nixpkgs.nixlore.dev>
In-Reply-To: <190080@nixpkgs.nixlore.dev>
References: <190080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190080/commits/b4c582b78f63c7a1f9d1c73e856efa32368f61a1
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/twtxt/default.nix | 15 +++++++++++++--
 1 file changed, 13 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/twtxt/default.nix b/pkgs/applications/networking/twtxt/default.nix
index 792c13aa23fa..7305a78cad72 100644
--- a/pkgs/applications/networking/twtxt/default.nix
+++ b/pkgs/applications/networking/twtxt/default.nix
@@ -1,4 +1,4 @@
-{ lib, fetchFromGitHub, buildPythonApplication, aiohttp, python-dateutil, humanize, click, pytestCheckHook, tox }:
+{ lib, fetchpatch, fetchFromGitHub, buildPythonApplication, aiohttp, nest-asyncio, python-dateutil, humanize, click, pytestCheckHook, tox }:
 
 buildPythonApplication rec {
   pname = "twtxt";
@@ -11,6 +11,17 @@ buildPythonApplication rec {
     sha256 = "sha256-AdM95G2Vz3UbVPI7fs8/D78BMxscbTGrCpIyyHzSmho=";
   };
 
+  patches = [
+    (fetchpatch { # buckket/twtxt#165
+      url = "https://github.com/buckket/twtxt/commit/9f58c95ac8bc313ff0e074cd886467ed3debfd1c.patch";
+      sha256 = "sha256-WNU1hYBJ5oE2RL/u17Z78KA6KZkVkXC8rjc5BzRijbE=";
+    })
+    (fetchpatch { # buckket/twtxt#167
+      url = "https://github.com/buckket/twtxt/commit/be1d5e906f3c788356e8e288bf66b05d2e2e2b03.patch";
+      sha256 = "sha256-mWUHqGE97BvldY34gQWUK+GMcAEFLEqdvPEeeucqX4M=";
+    })
+  ];
+
   # Relax some dependencies
   postPatch = ''
     substituteInPlace setup.py \
@@ -19,7 +30,7 @@ buildPythonApplication rec {
       --replace 'humanize>=0.5.1,<1' 'humanize'
   '';
 
-  propagatedBuildInputs = [ aiohttp python-dateutil humanize click ];
+  propagatedBuildInputs = [ aiohttp python-dateutil nest-asyncio humanize click ];
 
   checkInputs = [ pytestCheckHook tox ];
 
