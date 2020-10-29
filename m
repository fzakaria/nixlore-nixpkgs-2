From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] gtypist: Patch shebangs in configure script
Date: Thu, 29 Oct 2020 14:21:44 +0000
Message-ID: <102052.patch.31e4c3064568@nixpkgs.nixlore.dev>
In-Reply-To: <102052@nixpkgs.nixlore.dev>
References: <102052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102052/commits/31e4c306456818029d5891b1863566236ab21e1e
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/gtypist/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/games/gtypist/default.nix b/pkgs/games/gtypist/default.nix
index ae12c325306b..12b1b3372cee 100644
--- a/pkgs/games/gtypist/default.nix
+++ b/pkgs/games/gtypist/default.nix
@@ -12,6 +12,10 @@ stdenv.mkDerivation rec {
   buildInputs = [ makeWrapper ncurses perl fortune ]
    ++ stdenv.lib.optional stdenv.isDarwin libiconv;
 
+  preConfigure = "
+    patchShebangs ./configure
+  ";
+
   preFixup = ''
      wrapProgram "$out/bin/typefortune" \
        --prefix PATH : "${fortune}/bin" \
