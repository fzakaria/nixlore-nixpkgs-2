From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] hyphen: add perl for the substrings.pl shebang
Date: Sun, 13 Dec 2026 20:20:14 +0000
Message-ID: <601996.patch.f7234b13eaca@nixpkgs.nixlore.dev>
In-Reply-To: <601996@nixpkgs.nixlore.dev>
References: <601996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601996/commits/f7234b13eaca81718d8147a04e76d79073da8018
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hy/hyphen/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/hy/hyphen/package.nix b/pkgs/by-name/hy/hyphen/package.nix
index 1be6ebb50247..c919168d6dae 100644
--- a/pkgs/by-name/hy/hyphen/package.nix
+++ b/pkgs/by-name/hy/hyphen/package.nix
@@ -15,6 +15,10 @@ stdenv.mkDerivation (finalAttrs: {
     perl
   ];
 
+  buildInputs = [
+    perl # Shebangs of bin/substrings.pl
+  ];
+
   strictDeps = true;
 
   src = fetchFromGitHub {
