From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] dar: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 20:18:12 +0000
Message-ID: <601522.patch.e4e159a422c7@nixpkgs.nixlore.dev>
In-Reply-To: <601522@nixpkgs.nixlore.dev>
References: <601522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601522/commits/e4e159a422c75a00961e50fd012eaef5b5e2ddd9
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/da/dar/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/da/dar/package.nix b/pkgs/by-name/da/dar/package.nix
index c01e349264c6..57590b72c1f2 100644
--- a/pkgs/by-name/da/dar/package.nix
+++ b/pkgs/by-name/da/dar/package.nix
@@ -34,6 +34,9 @@ stdenv.mkDerivation (finalAttrs: {
     "dev"
   ];
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [ which ];
 
   buildInputs = [
@@ -62,6 +65,7 @@ stdenv.mkDerivation (finalAttrs: {
     "--disable-dar-static"
     "--disable-build-html"
     "--enable-threadar"
+    "--with-gpgme-prefix=${lib.getDev gpgme}"
   ];
 
   hardeningDisable = [ "format" ];
