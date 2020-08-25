From: =?utf-8?q?Andr=C3=A9-Patrick_Bubel?= <code@apb.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libgdiplus: enable parallel building
Date: Tue, 25 Aug 2020 05:46:24 +0000
Message-ID: <96237.patch.573920313455@nixpkgs.nixlore.dev>
In-Reply-To: <96237@nixpkgs.nixlore.dev>
References: <96237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96237/commits/5739203134552e6b77869b437475ae5cd895cf57
X-GitHub-Login: Moredread
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libgdiplus/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/libraries/libgdiplus/default.nix b/pkgs/development/libraries/libgdiplus/default.nix
index 1ff02a8709d4..70043d1132d0 100644
--- a/pkgs/development/libraries/libgdiplus/default.nix
+++ b/pkgs/development/libraries/libgdiplus/default.nix
@@ -23,6 +23,8 @@ stdenv.mkDerivation rec {
 
   configureFlags = stdenv.lib.optional stdenv.cc.isClang "--host=${stdenv.hostPlatform.system}";
 
+  enableParallelBuilding = true;
+
   buildInputs =
     [ glib cairo fontconfig libtiff giflib
       libjpeg libpng libXrender libexif
