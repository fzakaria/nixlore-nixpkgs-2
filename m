From: =?utf-8?q?Janne_He=C3=9F?= <janne@hess.ooo>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vim: Fix CVE-2021-3770, CVE-2021-3778, CVE-2021-3796
Date: Fri, 01 Oct 2021 13:22:07 +0000
Message-ID: <140151.patch.b9ce8323bab8@nixpkgs.nixlore.dev>
In-Reply-To: <140151@nixpkgs.nixlore.dev>
References: <140151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140151/commits/b9ce8323bab8451bfef851d749bd4fddf0c85b1d
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See also https://www.openwall.com/lists/oss-security/2021/10/01/1
---
 pkgs/applications/editors/vim/default.nix | 20 +++++++++++++++++++-
 1 file changed, 19 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/vim/default.nix b/pkgs/applications/editors/vim/default.nix
index 2cda81c2588a..9f003f685f38 100644
--- a/pkgs/applications/editors/vim/default.nix
+++ b/pkgs/applications/editors/vim/default.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, fetchurl, callPackage, ncurses, gettext, pkg-config
+{ lib, stdenv, fetchurl, fetchpatch, callPackage, ncurses, gettext, pkg-config
 # default vimrc
 , vimrc ? fetchurl {
     name = "default-vimrc";
@@ -21,6 +21,24 @@ stdenv.mkDerivation {
   buildInputs = [ ncurses ]
     ++ lib.optionals stdenv.hostPlatform.isDarwin [ Carbon Cocoa ];
 
+  patches = [
+    (fetchpatch {
+      url = "https://github.com/vim/vim/commit/b7081e135a16091c93f6f5f7525a5c58fb7ca9f9.patch";
+      name = "CVE-2021-3770.patch";
+      sha256 = "0xk5q1lsq99hinrwnfdi01i0zzr9s9f0bfq8244bb0nvwadlq302";
+    })
+    (fetchpatch {
+      url = "https://github.com/vim/vim/commit/65b605665997fad54ef39a93199e305af2fe4d7f.patch";
+      name = "CVE-2021-3778.patch";
+      sha256 = "1s4nbaz2nfl96zdnh8xwf6vsrby7xf6pjbfkc4c5y3h0mf2llb2h";
+    })
+    (fetchpatch {
+      url = "https://github.com/vim/vim/commit/35a9a00afcb20897d462a766793ff45534810dc3.patch";
+      name = "CVE-2021-3796.patch";
+      sha256 = "0d538dkgkdfp3z501bifgm4c8amlqdp3mjqjmhdd9cadza4amix9";
+    })
+  ];
+
   configureFlags = [
     "--enable-multibyte"
     "--enable-nls"
