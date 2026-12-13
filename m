From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] rbenv: enable strictDeps and structuredAttrs
Date: Sun, 13 Dec 2026 21:42:41 +0000
Message-ID: <602059.patch.85a889543126@nixpkgs.nixlore.dev>
In-Reply-To: <602059@nixpkgs.nixlore.dev>
References: <602059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602059/commits/85a8895431263e642fa12543bcfa4ddb682577e8
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rb/rbenv/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/rb/rbenv/package.nix b/pkgs/by-name/rb/rbenv/package.nix
index 1e59610fadb5..7bc66e92c203 100644
--- a/pkgs/by-name/rb/rbenv/package.nix
+++ b/pkgs/by-name/rb/rbenv/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  bashNonInteractive,
   installShellFiles,
 }:
 
@@ -9,7 +10,12 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "rbenv";
   version = "1.3.2";
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [ installShellFiles ];
+  # Shebangs of the libexec scripts
+  buildInputs = [ bashNonInteractive ];
 
   src = fetchFromGitHub {
     owner = "rbenv";
