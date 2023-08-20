From: "figsoda" <figsoda@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] expr: 1.14.0 -> 1.14.1
Date: Sun, 20 Aug 2023 20:42:14 +0000
Message-ID: <250420.patch.806ef309c5af@nixpkgs.nixlore.dev>
In-Reply-To: <250420@nixpkgs.nixlore.dev>
References: <250420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250420/commits/806ef309c5af7442359e0073832755fc86074913
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/antonmedv/expr/compare/v1.14.0...v1.14.1

Changelog: https://github.com/antonmedv/expr/releases/tag/v1.14.1
---
 pkgs/development/interpreters/expr/default.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/interpreters/expr/default.nix b/pkgs/development/interpreters/expr/default.nix
index d00b7fc01fd0..6db01f41eff1 100644
--- a/pkgs/development/interpreters/expr/default.nix
+++ b/pkgs/development/interpreters/expr/default.nix
@@ -5,21 +5,25 @@
 
 buildGoModule rec {
   pname = "expr";
-  version = "1.14.0";
+  version = "1.14.1";
 
   src = fetchFromGitHub {
     owner = "antonmedv";
     repo = "expr";
     rev = "v${version}";
-    hash = "sha256-K5UIBkuTXsMaSUhys2Ij7JCwdLE/aZiiipiSucgtkIk=";
+    hash = "sha256-X55l2pSlwrcxM4JFcd25yfc5AQJPzNrZRHEHPWPevHw=";
   };
 
   sourceRoot = "${src.name}/repl";
 
-  vendorHash = "sha256-Sc4Md9O32SOQIyEbIkkJUiowEhLtQN6JzTymk9o3nWE=";
+  vendorHash = "sha256-pX8Yk/md6I27PPmdwoixSMMbopDjXOOnXyUxq0D97YA=";
 
   ldflags = [ "-s" "-w" ];
 
+  postInstall = ''
+    mv $out/bin/{repl,expr}
+  '';
+
   meta = with lib; {
     description = "Expression language and expression evaluation for Go";
     homepage = "https://github.com/antonmedv/expr";
