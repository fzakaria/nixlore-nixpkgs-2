From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/9] matcha-rss-digest: redirect etc protocols on darwin
Date: Sun, 13 Dec 2026 20:01:59 +0000
Message-ID: <601987.patch.7b9789466483@nixpkgs.nixlore.dev>
In-Reply-To: <601987@nixpkgs.nixlore.dev>
References: <601987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601987/commits/7b978946648308f63b6140990525eedaeecc1e29
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/matcha-rss-digest/package.nix | 50 ++++++++++++-------
 1 file changed, 32 insertions(+), 18 deletions(-)

diff --git a/pkgs/by-name/ma/matcha-rss-digest/package.nix b/pkgs/by-name/ma/matcha-rss-digest/package.nix
index 8905b887c274..d8b97aa7f129 100644
--- a/pkgs/by-name/ma/matcha-rss-digest/package.nix
+++ b/pkgs/by-name/ma/matcha-rss-digest/package.nix
@@ -2,26 +2,40 @@
   lib,
   buildGoModule,
   fetchFromGitHub,
+  iana-etc,
+  libredirect,
+  stdenv,
 }:
 
-buildGoModule (finalAttrs: {
-  pname = "matcha-rss-digest";
-  version = "0.9.0";
+buildGoModule (
+  finalAttrs:
+  {
+    pname = "matcha-rss-digest";
+    version = "0.9.0";
 
-  src = fetchFromGitHub {
-    owner = "piqoni";
-    repo = "matcha";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-ezwZmJVJjbrrWJAsZ3+CUZ7K4WpA1HLKL9V+kTZTfj8=";
-  };
+    src = fetchFromGitHub {
+      owner = "piqoni";
+      repo = "matcha";
+      rev = "v${finalAttrs.version}";
+      hash = "sha256-ezwZmJVJjbrrWJAsZ3+CUZ7K4WpA1HLKL9V+kTZTfj8=";
+    };
 
-  vendorHash = "sha256-CURFy92K4aNF9xC8ik6RDadRAvlw8p3Xc+gWE2un6cc=";
+    vendorHash = "sha256-CURFy92K4aNF9xC8ik6RDadRAvlw8p3Xc+gWE2un6cc=";
 
-  meta = {
-    homepage = "https://github.com/piqoni/matcha";
-    description = "Daily digest generator from a list of RSS feeds";
-    license = lib.licenses.mit;
-    mainProgram = "matcha";
-    maintainers = [ ];
-  };
-})
+    meta = {
+      homepage = "https://github.com/piqoni/matcha";
+      description = "Daily digest generator from a list of RSS feeds";
+      license = lib.licenses.mit;
+      mainProgram = "matcha";
+      maintainers = [ ];
+    };
+  }
+  // lib.optionalAttrs stdenv.hostPlatform.isDarwin {
+    nativeCheckInputs = [ libredirect.hook ];
+
+    preCheck = ''
+      # modernc.org/libc reads /etc/protocols and /etc/services during init
+      export NIX_REDIRECTS=/etc/protocols=${iana-etc}/etc/protocols:/etc/services=${iana-etc}/etc/services
+    '';
+  }
+)
