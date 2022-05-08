From: "Dmitry Bogatov" <git#v1@kaction.cc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] uwsgi: build offline documentation
Date: Sun, 08 May 2022 02:58:57 +0000
Message-ID: <172018.patch.19e90c8ff016@nixpkgs.nixlore.dev>
In-Reply-To: <172018@nixpkgs.nixlore.dev>
References: <172018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172018/commits/19e90c8ff0160e3aa369453fc20d4dca9fb01fd8
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/uwsgi/default.nix | 13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/uwsgi/default.nix b/pkgs/servers/uwsgi/default.nix
index e8bfed1ab89b..e4b938a55fad 100644
--- a/pkgs/servers/uwsgi/default.nix
+++ b/pkgs/servers/uwsgi/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, nixosTests, lib, fetchurl, pkg-config, jansson, pcre
+{ stdenv, nixosTests, lib, fetchurl, pkg-config, jansson, pcre, fetchFromGitHub
 # plugins: list of strings, eg. [ "python2" "python3" ]
 , plugins ? []
 , pam, withPAM ? stdenv.isLinux
@@ -60,6 +60,7 @@ in
 stdenv.mkDerivation rec {
   pname = "uwsgi";
   version = "2.0.20";
+  outputs = ["out" "doc"];
 
   src = fetchurl {
     url = "https://projects.unbit.it/downloads/${pname}-${version}.tar.gz";
@@ -72,7 +73,7 @@ stdenv.mkDerivation rec {
         ./missing-arginfo-php8.patch # https://github.com/unbit/uwsgi/issues/2356
   ];
 
-  nativeBuildInputs = [ python3 pkg-config ];
+  nativeBuildInputs = [ python3 pkg-config python3.pkgs.sphinxHook ];
 
   buildInputs =  [ jansson pcre ]
               ++ lib.optional withPAM pam
@@ -92,6 +93,14 @@ stdenv.mkDerivation rec {
     inherit python2 python3;
   };
 
+  # Documentation is maintained separately, without any releases.
+  sphinxRoot = fetchFromGitHub {
+    owner = "unbit";
+    repo = "uwsgi-docs";
+    rev = "d278af14178fab1297c284b52265e37e519c40bc";
+    sha256 = "0v9yazd45kp0g77if0fqmqz0253asz1p6vr16zrmmn7wmj3szi9g";
+  };
+
   postPatch = ''
     for f in uwsgiconfig.py plugins/*/uwsgiplugin.py; do
       substituteInPlace "$f" \
