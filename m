From: =?utf-8?q?Fabi=C3=A1n_Heredia_Montiel?= <fabianhjr@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] jetbrains.jdk: mark as broken on darwin
Date: Fri, 29 Jul 2022 18:36:03 +0000
Message-ID: <183763.patch.420b83db3541@nixpkgs.nixlore.dev>
In-Reply-To: <183763@nixpkgs.nixlore.dev>
References: <183763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183763/commits/420b83db35415a1179d7f2485f6341e236c0c939
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Context: https://github.com/NixOS/nixpkgs/pull/183763
---
 pkgs/development/compilers/jetbrains-jdk/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/compilers/jetbrains-jdk/default.nix b/pkgs/development/compilers/jetbrains-jdk/default.nix
index 27ea63173b20..8f7896aa6bfa 100644
--- a/pkgs/development/compilers/jetbrains-jdk/default.nix
+++ b/pkgs/development/compilers/jetbrains-jdk/default.nix
@@ -35,6 +35,8 @@ openjdk17.overrideAttrs (oldAttrs: rec {
     homepage = "https://confluence.jetbrains.com/display/JBR/JetBrains+Runtime";
     inherit (openjdk17.meta) license platforms mainProgram;
     maintainers = with maintainers; [ edwtjo ];
+
+    broken = stdenv.isDarwin;
   };
 
   passthru = oldAttrs.passthru // {
