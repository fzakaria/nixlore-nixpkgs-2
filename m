From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] time-ghc-modules: enable strictDeps and structuredAttrs
Date: Sun, 13 Dec 2026 22:03:57 +0000
Message-ID: <602071.patch.0c414af61e50@nixpkgs.nixlore.dev>
In-Reply-To: <602071@nixpkgs.nixlore.dev>
References: <602071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602071/commits/0c414af61e5036aa3a9f468faf21f07c44f11e7b
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ti/time-ghc-modules/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/ti/time-ghc-modules/package.nix b/pkgs/by-name/ti/time-ghc-modules/package.nix
index b2ed0eef3c2f..3b151bb58686 100644
--- a/pkgs/by-name/ti/time-ghc-modules/package.nix
+++ b/pkgs/by-name/ti/time-ghc-modules/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  bashNonInteractive,
   makeWrapper,
   sqlite,
   python3,
@@ -21,8 +22,14 @@ stdenv.mkDerivation (finalAttrs: {
     sha256 = "sha256-/PhJAhP3KCWFyeSk8e5JV0cpBueH/eVDwQTMZSnnZCo=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [ makeWrapper ];
 
+  # Shebangs of time-ghc-modules and lib/process
+  buildInputs = [ bashNonInteractive ];
+
   buildPhase = ''
     runHook preBuild
 
