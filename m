From: =?utf-8?q?R=C3=A9my_Gr=C3=BCnblatt?= <remy@grunblatt.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Python is python3
Date: Wed, 14 Dec 2022 14:42:40 +0000
Message-ID: <206087.patch.5ac8a025b592@nixpkgs.nixlore.dev>
In-Reply-To: <206087@nixpkgs.nixlore.dev>
References: <206087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206087/commits/5ac8a025b5925f62510937bd03cd5382c79f0c33
X-GitHub-Login: rgrunbla
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/science/networking/ns-3/default.nix           | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/science/networking/ns-3/default.nix b/pkgs/development/libraries/science/networking/ns-3/default.nix
index 2f1993e5721c..577fc92af9e3 100644
--- a/pkgs/development/libraries/science/networking/ns-3/default.nix
+++ b/pkgs/development/libraries/science/networking/ns-3/default.nix
@@ -1,6 +1,6 @@
 { stdenv
 , fetchFromGitLab
-, python3
+, python
 , cmake
 
 , sqlite
@@ -48,7 +48,7 @@
 }:
 
 let
-  pythonEnv = python3.withPackages (ps:
+  pythonEnv = python.withPackages (ps:
     lib.optional withManual ps.sphinx
     ++ lib.optionals pythonSupport (with ps;[ pybindgen pygccxml cppyy ])
   );
@@ -64,7 +64,7 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-Oj3u2P98dl2Lvyg51F/6XBdLr+8PcmT00TCVgGb30Xc=";
   };
 
-  nativeBuildInputs = [ python3 cmake ];
+  nativeBuildInputs = [ python cmake ];
 
   buildInputs = [ gtk3 sqlite cmake-format harfbuzz libxml2 sphinx gsl ]
     ++ lib.optionals pythonSupport [ castxml ncurses ]
