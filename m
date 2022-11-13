From: "hacker1024" <hacker1024@users.sourceforge.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 67/78] dart.fetch-dart-deps: Add hook runtime dependencies
Date: Sun, 13 Nov 2022 13:26:25 +0000
Message-ID: <201027.patch.4f5dd08fe8a8@nixpkgs.nixlore.dev>
In-Reply-To: <201027@nixpkgs.nixlore.dev>
References: <201027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201027/commits/4f5dd08fe8a8bf81f636074a99dd4264faf017bb
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/dart/fetch-dart-deps/default.nix | 1 +
 pkgs/build-support/flutter/default.nix              | 2 --
 2 files changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/build-support/dart/fetch-dart-deps/default.nix b/pkgs/build-support/dart/fetch-dart-deps/default.nix
index 460bba2b1b62..a3ab2c2c73a2 100644
--- a/pkgs/build-support/dart/fetch-dart-deps/default.nix
+++ b/pkgs/build-support/dart/fetch-dart-deps/default.nix
@@ -158,5 +158,6 @@ in
   # work at all anyway due to https://github.com/NixOS/nix/issues/6660.
   name = "${name}-dart-deps-setup-hook";
   substitutions = { inherit deps; };
+  propagatedBuildInputs = [ dart git ];
   passthru.files = deps.outPath;
 }) ./setup-hook.sh
diff --git a/pkgs/build-support/flutter/default.nix b/pkgs/build-support/flutter/default.nix
index f85c7a19ce2e..152b2dd888cc 100644
--- a/pkgs/build-support/flutter/default.nix
+++ b/pkgs/build-support/flutter/default.nix
@@ -5,7 +5,6 @@
 , llvmPackages_13
 , cacert
 , flutter
-, git
 }:
 
 # absolutely no mac support for now
@@ -39,7 +38,6 @@ let
     makeWrapper
     deps
     flutter
-    git
   ] ++ nativeBuildInputs;
 
   configurePhase = ''
