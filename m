From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] color-transformation-language: enable strictDeps and structuredAttrs
Date: Sun, 13 Dec 2026 21:51:47 +0000
Message-ID: <602063.patch.69f8a13d3e34@nixpkgs.nixlore.dev>
In-Reply-To: <602063@nixpkgs.nixlore.dev>
References: <602063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602063/commits/69f8a13d3e342fb362f3350c6f5dfa306411ae72
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/color-transformation-language/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/co/color-transformation-language/package.nix b/pkgs/by-name/co/color-transformation-language/package.nix
index c818c7aa0300..3302d49d0ff8 100644
--- a/pkgs/by-name/co/color-transformation-language/package.nix
+++ b/pkgs/by-name/co/color-transformation-language/package.nix
@@ -19,8 +19,14 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-X6W6IXZUMBTZJTzpAk7FmoEhSPELTmhYv68dZmqUJ2g=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     cmake
+  ];
+
+  buildInputs = [
     openexr
     libtiff
     aces-container
