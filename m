From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 9/9] leiningen: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 20:24:25 +0000
Message-ID: <601527.patch.6222e92e5562@nixpkgs.nixlore.dev>
In-Reply-To: <601527@nixpkgs.nixlore.dev>
References: <601527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601527/commits/6222e92e5562edbf87163a68bf0b1895335ff5b8
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/le/leiningen/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/le/leiningen/package.nix b/pkgs/by-name/le/leiningen/package.nix
index f06f6d58ed8c..9da9d18bb702 100644
--- a/pkgs/by-name/le/leiningen/package.nix
+++ b/pkgs/by-name/le/leiningen/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchurl,
   makeWrapper,
+  bashNonInteractive,
   coreutils,
   jdk,
   rlwrap,
@@ -26,7 +27,12 @@ stdenv.mkDerivation (finalAttrs: {
 
   dontUnpack = true;
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [ makeWrapper ];
+  # Shebang of lein
+  buildInputs = [ bashNonInteractive ];
   propagatedBuildInputs = [ jdk ];
 
   # the jar is not in share/java, because it's a standalone jar and should
