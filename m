From: "freezeboy" <freezeboy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] _3proxy: 0.8.13 -> 0.9.3
Date: Mon, 28 Dec 2020 21:33:18 +0000
Message-ID: <107841.patch.02e8041e721f@nixpkgs.nixlore.dev>
In-Reply-To: <107841@nixpkgs.nixlore.dev>
References: <107841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107841/commits/02e8041e721ff6fae6ccc0bce7f7e408b20373ec
X-GitHub-Login: freezeboy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/3proxy/default.nix | 17 +++++++++--------
 1 file changed, 9 insertions(+), 8 deletions(-)

diff --git a/pkgs/applications/networking/3proxy/default.nix b/pkgs/applications/networking/3proxy/default.nix
index f89d6eebb5ef..6636691468ea 100644
--- a/pkgs/applications/networking/3proxy/default.nix
+++ b/pkgs/applications/networking/3proxy/default.nix
@@ -2,25 +2,26 @@
 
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
+    sha256 = "9aopwyz0U2bYTvx5YWLJo9EE8Xfb51IOguHRJodjpm8=";
   };
+
   makeFlags = [
+    "-f Makefile.Linux"
     "INSTALL=${coreutils}/bin/install"
-    "prefix=$(out)"
+    "DESTDIR=${placeholder "out"}"
   ];
-  preConfigure = ''
-    ln -s Makefile.Linux Makefile
-  '';
+
   meta = with lib; {
     description = "Tiny free proxy server";
     homepage = "https://github.com/z3APA3A/3proxy";
-    license = licenses.gpl2;
+    license = licenses.bsd2;
     platforms = platforms.linux;
-    maintainers = [ maintainers.misuzu ];
+    maintainers = with maintainers; [ misuzu ];
   };
 }
