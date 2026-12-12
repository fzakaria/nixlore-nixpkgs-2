From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] couchdb-dump: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 22:57:42 +0000
Message-ID: <601577.patch.397fc7e0c6b7@nixpkgs.nixlore.dev>
In-Reply-To: <601577@nixpkgs.nixlore.dev>
References: <601577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601577/commits/397fc7e0c6b7d2e1a07981a25498514c14efe76f
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/couchdb-dump/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/co/couchdb-dump/package.nix b/pkgs/by-name/co/couchdb-dump/package.nix
index 48bed57200b2..bbb06f9207a4 100644
--- a/pkgs/by-name/co/couchdb-dump/package.nix
+++ b/pkgs/by-name/co/couchdb-dump/package.nix
@@ -3,6 +3,7 @@
   lib,
   fetchFromGitHub,
   makeWrapper,
+  bashNonInteractive,
   coreutils,
   curl,
   gawk,
@@ -22,8 +23,14 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-fBvbt/1ukpvcu8Aa/uAmVzw0ms8Sp35WLJPvHs9E9Bc=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [ makeWrapper ];
 
+  # Shebang of couchdb-dump
+  buildInputs = [ bashNonInteractive ];
+
   patches = [ ./gsed.patch ];
 
   installPhase = ''
