From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] libresprite: enable strictDeps and structuredAttrs
Date: Sun, 13 Dec 2026 21:21:26 +0000
Message-ID: <602046.patch.afc2d5aafb8e@nixpkgs.nixlore.dev>
In-Reply-To: <602046@nixpkgs.nixlore.dev>
References: <602046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602046/commits/afc2d5aafb8ebf3920d4786fc3104edc20db18d3
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libresprite/package.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/libresprite/package.nix b/pkgs/by-name/li/libresprite/package.nix
index c6081747647a..252075849d7b 100644
--- a/pkgs/by-name/li/libresprite/package.nix
+++ b/pkgs/by-name/li/libresprite/package.nix
@@ -7,6 +7,7 @@
   pkg-config,
   ninja,
   gtest,
+  bashNonInteractive,
   curl,
   freetype,
   giflib,
@@ -47,6 +48,10 @@ stdenv.mkDerivation (finalAttrs: {
     # Nix provides libarchive directly via buildInputs.
     ./no-brew.patch
   ];
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     cmake
     pkg-config
@@ -73,7 +78,9 @@ stdenv.mkDerivation (finalAttrs: {
   ]
   ++ lib.optionals (!stdenv.hostPlatform.isDarwin) [
     libxi
-  ];
+  ]
+  # Shebang of libresprite-thumbnailer
+  ++ lib.optional (lib.meta.availableOn stdenv.hostPlatform bashNonInteractive) bashNonInteractive;
 
   cmakeFlags = [
     "-DWITH_DESKTOP_INTEGRATION=ON"
