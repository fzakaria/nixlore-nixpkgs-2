From: "Ran Xiao" <ben.xiao@me.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3.pkgs.detectron2: fix build
Date: Thu, 24 Aug 2023 11:47:28 +0000
Message-ID: <251151.patch.cb2a99a21772@nixpkgs.nixlore.dev>
In-Reply-To: <251151@nixpkgs.nixlore.dev>
References: <251151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251151/commits/cb2a99a21772dbc0582246be80a70d149aae755a
X-GitHub-Login: benxiao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/detectron2/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/detectron2/default.nix b/pkgs/development/python-modules/detectron2/default.nix
index e7870fbe47593..badf5bb087713 100644
--- a/pkgs/development/python-modules/detectron2/default.nix
+++ b/pkgs/development/python-modules/detectron2/default.nix
@@ -36,6 +36,7 @@
 , av
 , opencv4
 , pytest-mock
+, pybind11
 }:
 
 let
@@ -75,6 +76,8 @@ buildPythonPackage {
     which
   ];
 
+  buildInputs = [ pybind11 ];
+
   pythonRelaxDeps = [
     "black"
   ];
