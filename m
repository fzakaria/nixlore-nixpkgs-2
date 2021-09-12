From: "Samuel Ainsworth" <skainsworth@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python3Packages.mizani: use postPatch instead of patchPhase
Date: Sun, 12 Sep 2021 01:08:57 +0000
Message-ID: <137458.patch.bfb840de99d8@nixpkgs.nixlore.dev>
In-Reply-To: <137458@nixpkgs.nixlore.dev>
References: <137458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137458/commits/bfb840de99d8092d69ce47bd43e4945ae917db2a
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/development/python-modules/mizani/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mizani/default.nix b/pkgs/development/python-modules/mizani/default.nix
index b7561dd4faae..0861e7dc71ea 100644
--- a/pkgs/development/python-modules/mizani/default.nix
+++ b/pkgs/development/python-modules/mizani/default.nix
@@ -18,8 +18,7 @@ buildPythonPackage rec {
     sha256 = "04r53dp5jbklv8l9ncgc5wiq0gx25y73h65gmmbbfkxwgsl3w78l";
   };
 
-  # Patch out the pytest coverage checking.
-  patchPhase = ''
+  postPatch = ''
     substituteInPlace pytest.ini --replace " --cov=mizani --cov-report=xml" ""
   '';
 
