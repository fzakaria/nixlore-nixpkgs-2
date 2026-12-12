From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] shab: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 19:53:48 +0000
Message-ID: <601505.patch.d055a1729330@nixpkgs.nixlore.dev>
In-Reply-To: <601505@nixpkgs.nixlore.dev>
References: <601505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601505/commits/d055a172933050e82bb60e6a78c942ec94028717
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sh/shab/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/sh/shab/package.nix b/pkgs/by-name/sh/shab/package.nix
index c793df638327..38a2ba19f626 100644
--- a/pkgs/by-name/sh/shab/package.nix
+++ b/pkgs/by-name/sh/shab/package.nix
@@ -1,5 +1,6 @@
 {
   bash,
+  bashNonInteractive,
   stdenv,
   lib,
   runCommand,
@@ -20,6 +21,12 @@ let
       hash = "sha256-UW4tRZSir7KG7KXg0sOCd8kkIydEwZ6kdwxCeo0Ojgo=";
     };
 
+    strictDeps = true;
+    __structuredAttrs = true;
+
+    # Shebang of bin/shab
+    buildInputs = [ bashNonInteractive ];
+
     postPatch = ''
       for f in test.sh test/*.sh; do
         patchShebangs "$f"
