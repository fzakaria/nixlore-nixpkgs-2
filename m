From: "Ram Kromberg" <ramkromberg@mail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] metamorphose2: 0.9.0 -> 0.10.0
Date: Wed, 25 May 2022 17:30:32 +0000
Message-ID: <174560.patch.4a0a6218a525@nixpkgs.nixlore.dev>
In-Reply-To: <174560@nixpkgs.nixlore.dev>
References: <174560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174560/commits/4a0a6218a5258d79cbf32626fbbdb80cf6b8d099
X-GitHub-Login: RamKromberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../misc/metamorphose2/default.nix            | 27 ++++++++++---------
 1 file changed, 14 insertions(+), 13 deletions(-)

diff --git a/pkgs/applications/misc/metamorphose2/default.nix b/pkgs/applications/misc/metamorphose2/default.nix
index 277d00fe050b..86b4bc66d296 100644
--- a/pkgs/applications/misc/metamorphose2/default.nix
+++ b/pkgs/applications/misc/metamorphose2/default.nix
@@ -1,41 +1,42 @@
-{ lib, stdenv, fetchgit, makeWrapper, gettext
-, python27, python2Packages
+{ lib, stdenv, fetchFromGitHub, makeWrapper, gettext
+, python3
 }:
 
 stdenv.mkDerivation {
   pname = "metamorphose2";
-  version = "0.9.0beta";
+  version = "0.10.0beta";
 
   # exif-py vendored via submodule
-  # mutagen vendored via copy
-  src = fetchgit {
-    url = "https://github.com/metamorphose/metamorphose2.git";
-    #rev = "refs/tags/v2.${version}"; #for when wxPython3 support is released
-    rev = "d2bdd6a86340b9668e93b35a6a568894c9909d68";
-    sha256 = "0ivcb3c8hidrff0ivl4dnwa2p3ihpqjdbvdig8dhg9mm5phdbabn";
+  src = fetchFromGitHub {
+    owner = "timinaust";
+    repo = "metamorphose2";
+    rev = "ba0666dd02e4f3f58c1dadc309e7ec1cc13fe851";
+    sha256 = "0w9l1vyyswdhdwrmi71g23qyslvhg1xym4ksifd42vwf9dxy55qp";
+    fetchSubmodules = true;
   };
 
   postPatch = ''
+    rm -rf ./src/mutagen
     substituteInPlace messages/Makefile \
       --replace "\$(shell which msgfmt)" "${gettext}/bin/msgfmt"
   '';
 
   postInstall = ''
     rm $out/bin/metamorphose2
-    makeWrapper ${python27}/bin/python $out/bin/metamorphose2 \
+    makeWrapper ${python3.interpreter} $out/bin/metamorphose2 \
       --prefix PYTHONPATH : $PYTHONPATH:$(toPythonPath "$out") \
       --add-flags "-O $out/share/metamorphose2/metamorphose2.py -w=3"
   '';
 
-  buildInput = [ gettext python27 ];
+  buildInput = [ gettext python3 ];
   nativeBuildInputs = [ makeWrapper ];
-  propagatedBuildInputs = [ python2Packages.wxPython python2Packages.pillow ];
+  propagatedBuildInputs = with python3.pkgs; [ mutagen wxPython_4_1 pillow six ];
 
   makeFlags = [ "PREFIX=$(out)" ];
 
   meta = with lib; {
     description = "a graphical mass renaming program for files and folders";
-    homepage    = "https://github.com/metamorphose/metamorphose2";
+    homepage    = "https://github.com/timinaust/metamorphose2";
     license     = with licenses; gpl3Plus;
     maintainers = with maintainers; [ ramkromberg ];
     platforms   = with platforms; linux;
