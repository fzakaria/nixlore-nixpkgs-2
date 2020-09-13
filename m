From: "Olli Helenius" <liff@iki.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] uqm: fix build
Date: Sun, 13 Sep 2020 16:46:01 +0000
Message-ID: <97919.patch.bfb5c2819f5d@nixpkgs.nixlore.dev>
In-Reply-To: <97919@nixpkgs.nixlore.dev>
References: <97919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97919/commits/bfb5c2819f5d8d356659a95e78b3507c7edd433d
X-GitHub-Login: liff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/uqm/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/games/uqm/default.nix b/pkgs/games/uqm/default.nix
index bce8fde3acd6..b2a5b5fe3184 100644
--- a/pkgs/games/uqm/default.nix
+++ b/pkgs/games/uqm/default.nix
@@ -65,6 +65,8 @@ in stdenv.mkDerivation rec {
     ln -s "${videos}" "uqm-${version}/content/addons/3dovideo"
   '';
 
+  NIX_LDFLAGS = "-lpng";
+
   postPatch = ''
     # Using _STRINGS_H as include guard conflicts with glibc.
     sed -i -e '/^#/s/_STRINGS_H/_UQM_STRINGS_H/g' src/uqm/comm/*/strings.h
@@ -79,6 +81,7 @@ in stdenv.mkDerivation rec {
     echo "INPUT_install_bindir_VALUE='$out/bin'" >> config.state
     echo "INPUT_install_libdir_VALUE='$out/lib'" >> config.state
     echo "INPUT_install_sharedir_VALUE='$out/share'" >> config.state
+    echo "CHOICE_debug_VALUE=nodebug" >> config.state
     PREFIX=$out ./build.sh uqm config
   '';
 
