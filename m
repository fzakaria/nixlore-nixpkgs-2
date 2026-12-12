From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] git-remote-gcrypt: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 19:59:54 +0000
Message-ID: <601510.patch.2e5a87a0f124@nixpkgs.nixlore.dev>
In-Reply-To: <601510@nixpkgs.nixlore.dev>
References: <601510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601510/commits/2e5a87a0f1249398c5799814b434d3457345eb6b
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/git-remote-gcrypt/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/gi/git-remote-gcrypt/package.nix b/pkgs/by-name/gi/git-remote-gcrypt/package.nix
index 36b51b705101..f8b2c400e78e 100644
--- a/pkgs/by-name/gi/git-remote-gcrypt/package.nix
+++ b/pkgs/by-name/gi/git-remote-gcrypt/package.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   docutils,
   makeWrapper,
+  bashNonInteractive,
   gnupg,
   curl,
   rsync,
@@ -30,11 +31,17 @@ stdenv.mkDerivation rec {
     "man"
   ];
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     docutils
     makeWrapper
   ];
 
+  # Shebang of git-remote-gcrypt
+  buildInputs = [ bashNonInteractive ];
+
   installPhase = ''
     prefix="$out" ./install.sh
     wrapProgram "$out/bin/git-remote-gcrypt" \
