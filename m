From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] pngpp: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 19:44:45 +0000
Message-ID: <601499.patch.73061d1d45e5@nixpkgs.nixlore.dev>
In-Reply-To: <601499@nixpkgs.nixlore.dev>
References: <601499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601499/commits/73061d1d45e5de25244c9158e3360df0932c3b5e
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pn/pngpp/package.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/pn/pngpp/package.nix b/pkgs/by-name/pn/pngpp/package.nix
index 4202acbff77f..e2aa8ba37a34 100644
--- a/pkgs/by-name/pn/pngpp/package.nix
+++ b/pkgs/by-name/pn/pngpp/package.nix
@@ -26,10 +26,15 @@ stdenv.mkDerivation (finalAttrs: {
 
   postCheck = "cat test/test.log";
 
-  buildInputs = lib.optional docSupport doxygen;
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  nativeBuildInputs = lib.optional docSupport doxygen;
 
   propagatedBuildInputs = [ libpng ];
 
+  env.LIBPNG_CONFIG = "${lib.getDev libpng}/bin/libpng-config";
+
   preConfigure =
     lib.optionalString stdenv.hostPlatform.isDarwin ''
       substituteInPlace error.hpp --replace "#if (_POSIX_C_SOURCE >= 200112L || _XOPEN_SOURCE >= 600) && !_GNU_SOURCE" "#if (__clang__ || _POSIX_C_SOURCE >= 200112L || _XOPEN_SOURCE >= 600) && !_GNU_SOURCE"
