From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] cmc: enable strictDeps and structuredAttrs
Date: Sun, 13 Dec 2026 21:36:36 +0000
Message-ID: <602056.patch.73c49ebc35a9@nixpkgs.nixlore.dev>
In-Reply-To: <602056@nixpkgs.nixlore.dev>
References: <602056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602056/commits/73c49ebc35a90cf3fe6481d74c12ce80d75bdf37
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cm/cmc/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/cm/cmc/package.nix b/pkgs/by-name/cm/cmc/package.nix
index dde599bdddd6..083a36e27b99 100644
--- a/pkgs/by-name/cm/cmc/package.nix
+++ b/pkgs/by-name/cm/cmc/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchFromGitHub,
   bash,
+  bashNonInteractive,
   openssh,
   procps,
   makeWrapper,
@@ -19,7 +20,11 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-BJYXXyj3RmmKG6pficPbsqhDmBwcrHlvQhEK5Ptv1qo=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
   nativeBuildInputs = [ makeWrapper ];
+  # Shebang of cmc
+  buildInputs = [ bashNonInteractive ];
   installPhase = ''
     mkdir -p $out/bin
     cp cmc $out/bin/cmc
