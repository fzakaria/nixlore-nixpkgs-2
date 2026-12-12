From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] paperjam: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 19:41:39 +0000
Message-ID: <601494.patch.806c03dfda12@nixpkgs.nixlore.dev>
In-Reply-To: <601494@nixpkgs.nixlore.dev>
References: <601494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601494/commits/806c03dfda12d679bda6ca93208b0246faae268a
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/paperjam/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/pa/paperjam/package.nix b/pkgs/by-name/pa/paperjam/package.nix
index e6c9ea205897..7925b39478dd 100644
--- a/pkgs/by-name/pa/paperjam/package.nix
+++ b/pkgs/by-name/pa/paperjam/package.nix
@@ -17,10 +17,14 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-ooGRLQCpNfSQziCHPoe4LVIDu2GAMmvhvsYBhKyrMPw=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  nativeBuildInputs = [ asciidoc ];
+
   buildInputs = [
     qpdf
     libpaper
-    asciidoc
   ]
   ++ lib.optional stdenv.hostPlatform.isDarwin libiconv;
 
