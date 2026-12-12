From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] wg-friendly-peer-names: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 22:45:35 +0000
Message-ID: <601569.patch.5ad0a9a10401@nixpkgs.nixlore.dev>
In-Reply-To: <601569@nixpkgs.nixlore.dev>
References: <601569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601569/commits/5ad0a9a10401713981d66f24520e483db9b1eca7
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wg/wg-friendly-peer-names/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/wg/wg-friendly-peer-names/package.nix b/pkgs/by-name/wg/wg-friendly-peer-names/package.nix
index 0ae5dc92ace2..6dc4820dbcf4 100644
--- a/pkgs/by-name/wg/wg-friendly-peer-names/package.nix
+++ b/pkgs/by-name/wg/wg-friendly-peer-names/package.nix
@@ -2,6 +2,7 @@
   stdenv,
   lib,
   fetchFromGitHub,
+  bashNonInteractive,
   wireguard-tools,
 }:
 
@@ -16,6 +17,12 @@ stdenv.mkDerivation {
     hash = "sha256-aGxrABmR+aQO35RYo/zI2037clnGOW0Tr16p7M1fQqc=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  # Shebang of bin/wgg
+  buildInputs = [ bashNonInteractive ];
+
   installPhase = ''
     install -D wgg.sh $out/bin/wgg
   '';
