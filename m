From: "Masanori Ogino" <167209+omasanori@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kakoune-unwrapped: 2022.10.31 -> 2023.07.29
Date: Sat, 29 Jul 2023 22:23:23 +0000
Message-ID: <246107.patch.94fe86cae928@nixpkgs.nixlore.dev>
In-Reply-To: <246107@nixpkgs.nixlore.dev>
References: <246107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246107/commits/94fe86cae928be610d59d6b755571b79444de840
X-GitHub-Login: omasanori
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alongside, mark broken if Clang is used.
See https://github.com/mawww/kakoune/issues/4944 for details.

Signed-off-by: Masanori Ogino <167209+omasanori@users.noreply.github.com>
---
 pkgs/applications/editors/kakoune/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/kakoune/default.nix b/pkgs/applications/editors/kakoune/default.nix
index 77d75eb131ff..68e6136cfdb1 100644
--- a/pkgs/applications/editors/kakoune/default.nix
+++ b/pkgs/applications/editors/kakoune/default.nix
@@ -2,12 +2,12 @@
 
 stdenv.mkDerivation rec {
   pname = "kakoune-unwrapped";
-  version = "2022.10.31";
+  version = "2023.07.29";
   src = fetchFromGitHub {
     repo = "kakoune";
     owner = "mawww";
     rev = "v${version}";
-    sha256 = "sha256-vmzGaGl0KSjseSD/s6DXxvMUTmAle+Iv/ZP9llaFnXk=";
+    sha256 = "sha256-v+TX1fGzhBJvym3lLr8K9pWwwMlf1Lt6EiT1Xl3pRPI=";
   };
   makeFlags = [ "debug=no" "PREFIX=${placeholder "out"}" ];
 
@@ -38,5 +38,6 @@ stdenv.mkDerivation rec {
     mainProgram = "kak";
     maintainers = with maintainers; [ vrthra srapenne ];
     platforms = platforms.unix;
+    broken = stdenv.cc.isClang; # https://github.com/mawww/kakoune/issues/4944
   };
 }
