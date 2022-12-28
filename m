From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pkgsStatic.dash: fix build
Date: Wed, 28 Dec 2022 15:09:28 +0000
Message-ID: <208118.patch.b08fa40e6929@nixpkgs.nixlore.dev>
In-Reply-To: <208118@nixpkgs.nixlore.dev>
References: <208118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208118/commits/b08fa40e69294c2b745cc9bbff188839dfcc915a
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pkg-config wrapper does not provide a named binary.
---
 pkgs/shells/dash/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/shells/dash/default.nix b/pkgs/shells/dash/default.nix
index e9b4093249c5..e6113c0d7696 100644
--- a/pkgs/shells/dash/default.nix
+++ b/pkgs/shells/dash/default.nix
@@ -46,7 +46,7 @@ stdenv.mkDerivation rec {
 
   configureFlags = [ "--with-libedit" ];
   preConfigure = lib.optional stdenv.hostPlatform.isStatic ''
-    export LIBS="$(pkg-config --libs --static libedit)"
+    export LIBS="$(''${PKG_CONFIG:-pkg-config} --libs --static libedit)"
   '';
 
   enableParallelBuilding = true;
