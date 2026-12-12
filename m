From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] uudeview: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 23:03:49 +0000
Message-ID: <601580.patch.e036b6c1ba03@nixpkgs.nixlore.dev>
In-Reply-To: <601580@nixpkgs.nixlore.dev>
References: <601580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601580/commits/e036b6c1ba035d731ccfc90cf9d92ac196804632
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/uu/uudeview/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/uu/uudeview/package.nix b/pkgs/by-name/uu/uudeview/package.nix
index d14e02a8eb4a..2516feddac85 100644
--- a/pkgs/by-name/uu/uudeview/package.nix
+++ b/pkgs/by-name/uu/uudeview/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  bashNonInteractive,
   tcl,
   tk,
   autoreconfHook,
@@ -18,9 +19,13 @@ stdenv.mkDerivation {
     hash = "sha256-IdHxkrXe+2I+aJpZ0bhimXq4xEXE9HDXrL5DtCs7MKk=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   buildInputs = [
     tcl
     tk
+    bashNonInteractive # Shebang of xdeview
   ];
 
   nativeBuildInputs = [ autoreconfHook ];
@@ -28,6 +33,8 @@ stdenv.mkDerivation {
   configureFlags = [
     "--enable-tk=${tk.dev}"
     "--enable-tcl=${tcl}"
+    # tkConfig.sh, otherwise only found next to wish in PATH
+    "--with-libs=${tk}/lib"
   ];
 
   postPatch = ''
