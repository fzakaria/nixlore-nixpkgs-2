From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/23] treewide: remove no longer required RUSTONIG_SYSTEM_LIBONIG env
Date: Wed, 14 Jun 2023 23:33:32 +0000
Message-ID: <237849.patch.6e0aed69226a@nixpkgs.nixlore.dev>
In-Reply-To: <237849@nixpkgs.nixlore.dev>
References: <237849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237849/commits/6e0aed69226a07eeb6a0406539446f7db6bb740c
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/oranda/default.nix                 | 1 -
 pkgs/applications/misc/zola/default.nix                   | 2 --
 pkgs/applications/version-management/delta/default.nix    | 4 ----
 pkgs/applications/version-management/git-dive/default.nix | 2 --
 pkgs/development/tools/misc/namaka/default.nix            | 1 -
 pkgs/tools/misc/boxxy/default.nix                         | 4 ----
 pkgs/tools/misc/broot/default.nix                         | 2 --
 pkgs/tools/misc/codemov/default.nix                       | 4 ----
 pkgs/tools/misc/codevis/default.nix                       | 4 ----
 pkgs/tools/misc/vector/default.nix                        | 1 -
 pkgs/tools/text/termbook/default.nix                      | 4 ----
 11 files changed, 29 deletions(-)

diff --git a/pkgs/applications/misc/oranda/default.nix b/pkgs/applications/misc/oranda/default.nix
index 9bc9d68fb44e..9e83d243d71a 100644
--- a/pkgs/applications/misc/oranda/default.nix
+++ b/pkgs/applications/misc/oranda/default.nix
@@ -44,7 +44,6 @@ rustPlatform.buildRustPackage rec {
   ];
 
   env = {
-    RUSTONIG_SYSTEM_LIBONIG = true;
     ZSTD_SYS_USE_PKG_CONFIG = true;
   };
 
diff --git a/pkgs/applications/misc/zola/default.nix b/pkgs/applications/misc/zola/default.nix
index ca5a4684a48c..ef4013f0fff5 100644
--- a/pkgs/applications/misc/zola/default.nix
+++ b/pkgs/applications/misc/zola/default.nix
@@ -39,8 +39,6 @@ rustPlatform.buildRustPackage rec {
     CoreServices
   ];
 
-  RUSTONIG_SYSTEM_LIBONIG = true;
-
   postInstall = ''
     installShellCompletion --cmd zola \
       --bash <($out/bin/zola completion bash) \
diff --git a/pkgs/applications/version-management/delta/default.nix b/pkgs/applications/version-management/delta/default.nix
index 79c511ec2c8c..09d321e706cd 100644
--- a/pkgs/applications/version-management/delta/default.nix
+++ b/pkgs/applications/version-management/delta/default.nix
@@ -35,10 +35,6 @@ rustPlatform.buildRustPackage rec {
 
   nativeCheckInputs = [ git ];
 
-  env = {
-    RUSTONIG_SYSTEM_LIBONIG = true;
-  };
-
   postInstall = ''
     installShellCompletion --cmd delta \
       etc/completion/completion.{bash,fish,zsh}
diff --git a/pkgs/applications/version-management/git-dive/default.nix b/pkgs/applications/version-management/git-dive/default.nix
index a843b5243352..bd79f0c2da6b 100644
--- a/pkgs/applications/version-management/git-dive/default.nix
+++ b/pkgs/applications/version-management/git-dive/default.nix
@@ -54,8 +54,6 @@ rustPlatform.buildRustPackage rec {
     git config --global user.email nixbld@example.com
   '';
 
-  RUSTONIG_SYSTEM_LIBONIG = true;
-
   meta = with lib; {
     description = "Dive into a file's history to find root cause";
     homepage = "https://github.com/gitext-rs/git-dive";
diff --git a/pkgs/development/tools/misc/namaka/default.nix b/pkgs/development/tools/misc/namaka/default.nix
index 185f24b47211..35077499155d 100644
--- a/pkgs/development/tools/misc/namaka/default.nix
+++ b/pkgs/development/tools/misc/namaka/default.nix
@@ -30,7 +30,6 @@ rustPlatform.buildRustPackage rec {
 
   env = {
     GEN_ARTIFACTS = "artifacts";
-    RUSTONIG_SYSTEM_LIBONIG = true;
   };
 
   postInstall = ''
diff --git a/pkgs/tools/misc/boxxy/default.nix b/pkgs/tools/misc/boxxy/default.nix
index fa6d5e9db064..f102f22ae854 100644
--- a/pkgs/tools/misc/boxxy/default.nix
+++ b/pkgs/tools/misc/boxxy/default.nix
@@ -27,10 +27,6 @@ rustPlatform.buildRustPackage rec {
     oniguruma
   ];
 
-  env = {
-    RUSTONIG_SYSTEM_LIBONIG = true;
-  };
-
   meta = with lib; {
     description = "Puts bad Linux applications in a box with only their files";
     homepage = "https://github.com/queer/boxxy";
diff --git a/pkgs/tools/misc/broot/default.nix b/pkgs/tools/misc/broot/default.nix
index 8b579e9403f7..afc084d9a442 100644
--- a/pkgs/tools/misc/broot/default.nix
+++ b/pkgs/tools/misc/broot/default.nix
@@ -39,8 +39,6 @@ rustPlatform.buildRustPackage rec {
     zlib
   ];
 
-  RUSTONIG_SYSTEM_LIBONIG = true;
-
   postPatch = ''
     # Fill the version stub in the man page. We can't fill the date
     # stub reproducibly.
diff --git a/pkgs/tools/misc/codemov/default.nix b/pkgs/tools/misc/codemov/default.nix
index dc3d708e30db..6b3ffba6de97 100644
--- a/pkgs/tools/misc/codemov/default.nix
+++ b/pkgs/tools/misc/codemov/default.nix
@@ -36,10 +36,6 @@ rustPlatform.buildRustPackage {
     oniguruma
   ];
 
-  env = {
-    RUSTONIG_SYSTEM_LIBONIG = true;
-  };
-
   postInstall = ''
     wrapProgram $out/bin/codemov \
       --prefix PATH : ${lib.makeBinPath [ ffmpeg git ]}
diff --git a/pkgs/tools/misc/codevis/default.nix b/pkgs/tools/misc/codevis/default.nix
index 464702432aa6..5eec15cdb159 100644
--- a/pkgs/tools/misc/codevis/default.nix
+++ b/pkgs/tools/misc/codevis/default.nix
@@ -26,10 +26,6 @@ rustPlatform.buildRustPackage rec {
     oniguruma
   ];
 
-  env = {
-    RUSTONIG_SYSTEM_LIBONIG = true;
-  };
-
   meta = with lib; {
     description = "A tool to take all source code in a folder and render them to one image";
     homepage = "https://github.com/sloganking/codevis";
diff --git a/pkgs/tools/misc/vector/default.nix b/pkgs/tools/misc/vector/default.nix
index ce4f1a8e419d..5fb7c0b5004d 100644
--- a/pkgs/tools/misc/vector/default.nix
+++ b/pkgs/tools/misc/vector/default.nix
@@ -63,7 +63,6 @@ rustPlatform.buildRustPackage {
   # needed for internal protobuf c wrapper library
   PROTOC = "${protobuf}/bin/protoc";
   PROTOC_INCLUDE = "${protobuf}/include";
-  RUSTONIG_SYSTEM_LIBONIG = true;
 
   TZDIR = "${tzdata}/share/zoneinfo";
 
diff --git a/pkgs/tools/text/termbook/default.nix b/pkgs/tools/text/termbook/default.nix
index ee9367038f63..b7663cba6d96 100644
--- a/pkgs/tools/text/termbook/default.nix
+++ b/pkgs/tools/text/termbook/default.nix
@@ -34,10 +34,6 @@ rustPlatform.buildRustPackage rec {
     darwin.apple_sdk.frameworks.Security
   ];
 
-  env = {
-    RUSTONIG_SYSTEM_LIBONIG = true;
-  };
-
   # update dependencies to fix build failure caused by unaligned packed structs
   postPatch = ''
     ln -sf ${./Cargo.lock} Cargo.lock
