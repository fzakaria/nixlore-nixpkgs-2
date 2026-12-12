From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] lukesmithxyz-bible-kjv: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 19:47:42 +0000
Message-ID: <601501.patch.fb83e12193fd@nixpkgs.nixlore.dev>
In-Reply-To: <601501@nixpkgs.nixlore.dev>
References: <601501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601501/commits/fb83e12193fd2e73b0bc3bc72f4c337a0d1ed29f
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lu/lukesmithxyz-bible-kjv/package.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/lu/lukesmithxyz-bible-kjv/package.nix b/pkgs/by-name/lu/lukesmithxyz-bible-kjv/package.nix
index c1fa03dc8795..b6bff6992f04 100644
--- a/pkgs/by-name/lu/lukesmithxyz-bible-kjv/package.nix
+++ b/pkgs/by-name/lu/lukesmithxyz-bible-kjv/package.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  bashNonInteractive,
   gawk,
   stdenv,
   fetchFromGitHub,
@@ -16,7 +17,13 @@ stdenv.mkDerivation {
     hash = "sha256-ii5SGZmO99VYbKdebfEbN3rL7LLSSQ0jm5mGqX2G3o0=";
   };
 
-  buildInputs = [ gawk ];
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  buildInputs = [
+    bashNonInteractive # Shebang of kjv
+    gawk
+  ];
 
   makeFlags = [ "PREFIX=$(out)" ];
 
