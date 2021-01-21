From: =?utf-8?q?Robert_Sch=C3=BCtz?= <dev@schuetz-co.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pythonPackages.fuse: add pythonImportsCheck
Date: Thu, 21 Jan 2021 07:09:18 +0000
Message-ID: <110279.patch.53e29a6e16d1@nixpkgs.nixlore.dev>
In-Reply-To: <110279@nixpkgs.nixlore.dev>
References: <110279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110279/commits/53e29a6e16d11496d74edb78fdd353a98c330e33
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/fuse-python/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/fuse-python/default.nix b/pkgs/development/python-modules/fuse-python/default.nix
index 0b2fe3cb8f5b..a130fab0d7eb 100644
--- a/pkgs/development/python-modules/fuse-python/default.nix
+++ b/pkgs/development/python-modules/fuse-python/default.nix
@@ -12,9 +12,11 @@ buildPythonPackage rec {
   buildInputs = [ fuse ];
   nativeBuildInputs = [ pkg-config ];
 
-  # no tests in the Pypi archive
+  # no tests implemented
   doCheck = false;
 
+  pythonImportsCheck = [ "fuse" ];
+
   meta = with lib; {
     description = "Python bindings for FUSE";
     homepage = "https://github.com/libfuse/python-fuse";
