From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] lsiutil: enable strictDeps and structuredAttrs
Date: Sun, 13 Dec 2026 09:59:51 +0000
Message-ID: <601765.patch.f3917d3d1382@nixpkgs.nixlore.dev>
In-Reply-To: <601765@nixpkgs.nixlore.dev>
References: <601765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601765/commits/f3917d3d138210b8714716008127669046c93fe3
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ls/lsiutil/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ls/lsiutil/package.nix b/pkgs/by-name/ls/lsiutil/package.nix
index da2ce10872f1..39a79d13ec52 100644
--- a/pkgs/by-name/ls/lsiutil/package.nix
+++ b/pkgs/by-name/ls/lsiutil/package.nix
@@ -14,6 +14,8 @@ stdenv.mkDerivation rec {
     url = "https://github.com/exactassembly/meta-xa-stm/raw/f96cf6e13f3c9c980f5651510dd96279b9b2af4f/recipes-support/lsiutil/files/lsiutil-${version}.tar.gz";
     sha256 = "sha256-aTi+EogY1aDWYq3anjRkjz1mzINVfUPQbOPHthxrvS4=";
   };
+  strictDeps = true;
+  __structuredAttrs = true;
 
   postPatch = ''
     substituteInPlace lsiutil.c \
