From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] malt: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 22:51:38 +0000
Message-ID: <601573.patch.e0843f9e3234@nixpkgs.nixlore.dev>
In-Reply-To: <601573@nixpkgs.nixlore.dev>
References: <601573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601573/commits/e0843f9e3234f96e78ee1bffefae19f09bb6daef
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/malt/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/ma/malt/package.nix b/pkgs/by-name/ma/malt/package.nix
index d6283f4fce23..bd9f2730af48 100644
--- a/pkgs/by-name/ma/malt/package.nix
+++ b/pkgs/by-name/ma/malt/package.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   cmake,
   nodejs,
+  bashNonInteractive,
   libelf,
   libunwind,
 }:
@@ -30,8 +31,12 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.cmakeBool "ENABLE_JEMALLOC" false)
   ];
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [ cmake ];
   buildInputs = [
+    bashNonInteractive # Shebang of malt
     libelf
     libunwind
   ];
