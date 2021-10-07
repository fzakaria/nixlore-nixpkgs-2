From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pytmx: 3.25 -> 3.26
Date: Thu, 07 Oct 2021 18:32:58 +0000
Message-ID: <140874.patch.9948ae9ae4ae@nixpkgs.nixlore.dev>
In-Reply-To: <140874@nixpkgs.nixlore.dev>
References: <140874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140874/commits/9948ae9ae4aeb190ddc21445f392871c2b4d2d80
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pytmx/default.nix           | 18 ++++++++++++------
 1 file changed, 12 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/pytmx/default.nix b/pkgs/development/python-modules/pytmx/default.nix
index 6d88f4b636b1..2058e443a57a 100644
--- a/pkgs/development/python-modules/pytmx/default.nix
+++ b/pkgs/development/python-modules/pytmx/default.nix
@@ -1,19 +1,25 @@
-{ lib, fetchFromGitHub
-, python, buildPythonPackage, isPy27
-, pygame, pyglet, pysdl2, six
+{ lib
+, fetchFromGitHub
+, python
+, buildPythonPackage
+, pythonOlder
+, pygame
+, pyglet
+, pysdl2
+, six
 }:
 
 buildPythonPackage rec {
   pname = "pytmx";
-  version = "3.25";
+  version = "3.26";
 
-  disabled = isPy27;
+  disabled = pythonOlder "3.7";
 
   src = fetchFromGitHub {
     owner = "bitcraft";
     repo = "PyTMX";
     rev = version;
-    sha256 = "0v07zhvzvl2qcqhjzgfzm8hgayq38gaqcxxkyhlq9n0hlk93nm97";
+    sha256 = "sha256-mBJ8DuwFppiyKhQNT8keFIcC4pjJgK1qPMeZlRvRtxU=";
   };
 
   propagatedBuildInputs = [ pygame pyglet pysdl2 six ];
