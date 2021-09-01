From: "Ben Wolsieffer" <benwolsieffer@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] buildbot: fix withPlugins
Date: Wed, 01 Sep 2021 22:17:47 +0000
Message-ID: <136420.patch.9d481165c96c@nixpkgs.nixlore.dev>
In-Reply-To: <136420@nixpkgs.nixlore.dev>
References: <136420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136420/commits/9d481165c96cee091c5f443112e5e158159f448f
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

buildPythonPackage started failing if there was no setup.py, so disable the
build and check phases. Also, fix the package name so the python version isn't
duplicated.
---
 pkgs/development/python-modules/buildbot/default.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/buildbot/default.nix b/pkgs/development/python-modules/buildbot/default.nix
index 2a193cecca17..3c5db01cdb68 100644
--- a/pkgs/development/python-modules/buildbot/default.nix
+++ b/pkgs/development/python-modules/buildbot/default.nix
@@ -8,8 +8,13 @@
 
 let
   withPlugins = plugins: buildPythonPackage {
-    name = "${package.name}-with-plugins";
+    pname = "${package.pname}-with-plugins";
+    inherit (package) version;
+
     dontUnpack = true;
+    dontBuild = true;
+    doCheck = false;
+
     nativeBuildInputs = [ makeWrapper ];
     propagatedBuildInputs = plugins ++ package.propagatedBuildInputs;
 
