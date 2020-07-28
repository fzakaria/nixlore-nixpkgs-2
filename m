From: "Ben Wolsieffer" <benwolsieffer@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.wxPython_4_0: enable format hardening
Date: Tue, 28 Jul 2020 22:10:17 +0000
Message-ID: <94108.patch.8b76b92065fa@nixpkgs.nixlore.dev>
In-Reply-To: <94108@nixpkgs.nixlore.dev>
References: <94108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94108/commits/8b76b92065fa720bab7b5300f0018bd48a8549e1
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was inherited from wxPython 3 and does not seem to be necessary.
---
 pkgs/development/python-modules/wxPython/4.0.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/python-modules/wxPython/4.0.nix b/pkgs/development/python-modules/wxPython/4.0.nix
index 53a3f6b1e319..cd1e5b063bdb 100644
--- a/pkgs/development/python-modules/wxPython/4.0.nix
+++ b/pkgs/development/python-modules/wxPython/4.0.nix
@@ -29,8 +29,6 @@ buildPythonPackage rec {
   nativeBuildInputs = [ pkgconfig which doxygen wxGTK ];
   buildInputs = [ ncurses wxGTK.gtk ];
 
-  hardeningDisable = [ "format" ];
-
   DOXYGEN = "${doxygen}/bin/doxygen";
 
   preConfigure = lib.optionalString (!stdenv.isDarwin) ''
