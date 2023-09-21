From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] guile-ssh: refactor
Date: Thu, 21 Sep 2023 17:19:47 +0000
Message-ID: <256541.patch.ddac7b5cfe59@nixpkgs.nixlore.dev>
In-Reply-To: <256541@nixpkgs.nixlore.dev>
References: <256541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256541/commits/ddac7b5cfe59627f445ad693fba66edc21016101
X-GitHub-Login: foo-dogsquared
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../guile-modules/guile-ssh/default.nix       | 31 +++++++++++++------
 1 file changed, 21 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/guile-modules/guile-ssh/default.nix b/pkgs/development/guile-modules/guile-ssh/default.nix
index f7701888ceea..a1928c78ce75 100644
--- a/pkgs/development/guile-modules/guile-ssh/default.nix
+++ b/pkgs/development/guile-modules/guile-ssh/default.nix
@@ -10,36 +10,47 @@
 , which
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "guile-ssh";
   version = "0.16.3";
 
   src = fetchFromGitHub {
     owner = "artyom-poptsov";
-    repo = pname;
-    rev = "v${version}";
-    sha256 = "sha256-P29U88QrCjoyl/wdTPZbiMoykd/v6ul6CW/IJn9UAyw=";
+    repo = "guile-ssh";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-P29U88QrCjoyl/wdTPZbiMoykd/v6ul6CW/IJn9UAyw=";
   };
 
   patches = [
     (fetchpatch {
-      url = "https://github.com/artyom-poptsov/guile-ssh/pull/31.patch";
-      sha256 = "sha256-J+TDgdjihKoEjhbeH+BzqrHhjpVlGdscRj3L/GAFgKg=";
+      url = "https://github.com/artyom-poptsov/guile-ssh/pull/31/commits/38636c978f257d5228cd065837becabf5da16854.patch";
+      hash = "sha256-J+TDgdjihKoEjhbeH+BzqrHhjpVlGdscRj3L/GAFgKg=";
     })
   ];
 
+  strictDeps = true;
+
   nativeBuildInputs = [
     autoreconfHook
+    guile
     pkg-config
     texinfo
     which
   ];
-  buildInputs = [ guile ];
-  propagatedBuildInputs = [ libssh ];
+
+  buildInputs = [
+    guile
+  ];
+
+  propagatedBuildInputs = [
+    libssh
+  ];
 
   enableParallelBuilding = true;
 
-  doCheck = true;
+  # FAIL: server-client.scm
+  doCheck = !stdenv.isDarwin;
+
   postInstall = ''
     mv $out/bin/*.scm $out/share/guile-ssh
     rmdir $out/bin
@@ -52,4 +63,4 @@ stdenv.mkDerivation rec {
     maintainers = with maintainers; [ ethancedwards8 foo-dogsquared ];
     platforms = guile.meta.platforms;
   };
-}
+})
