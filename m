From: "misuzu" <bakalolka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] _3proxy: 0.8.13 -> 0.9.3
Date: Thu, 22 Oct 2020 19:29:28 +0000
Message-ID: <101412.patch.8a2b08dec571@nixpkgs.nixlore.dev>
In-Reply-To: <101412@nixpkgs.nixlore.dev>
References: <101412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101412/commits/8a2b08dec571b9b19f1f00da020ba1b33dcaaa99
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/3proxy/default.nix             | 20 ++++++++++++-------
 1 file changed, 13 insertions(+), 7 deletions(-)

diff --git a/pkgs/applications/networking/3proxy/default.nix b/pkgs/applications/networking/3proxy/default.nix
index a1e54b502289..6544b8a5a475 100644
--- a/pkgs/applications/networking/3proxy/default.nix
+++ b/pkgs/applications/networking/3proxy/default.nix
@@ -1,21 +1,27 @@
-{ stdenv, fetchFromGitHub, coreutils }:
+{ stdenv, fetchFromGitHub, coreutils, nixosTests }:
 
 stdenv.mkDerivation rec {
   pname = "3proxy";
-  version = "0.8.13";
+  version = "0.9.3";
+
   src = fetchFromGitHub {
     owner = "z3APA3A";
     repo = pname;
     rev = version;
-    sha256 = "1k5rqldiyakhwhplazlhswkgy3psdkpxhn85605ncwaqx49qy8vk";
+    sha256 = "0vx6cf3jdlg1h8755ryvfzqh9ld3r5i62ygw9vc6clzl5k1jkapm";
   };
-  makeFlags = [
-    "INSTALL=${coreutils}/bin/install"
-    "prefix=$(out)"
-  ];
+
   preConfigure = ''
     ln -s Makefile.Linux Makefile
   '';
+
+  installPhase = ''
+    mkdir -p $out/libexec
+    make INSTALL=${coreutils}/bin/install CHROOTDIR=$out prefix=$out man_prefix=$out install-bin install-man
+  '';
+
+  passthru.tests._3proxy = nixosTests._3proxy;
+
   meta = with stdenv.lib; {
     description = "Tiny free proxy server";
     homepage = "https://github.com/z3APA3A/3proxy";
