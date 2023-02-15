From: =?utf-8?q?=D0=93=D0=BB=D0=B5=D0=BD=D0=B4=D0=B0?= <plan9git@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Changed patchPhase to postPatch
Date: Wed, 15 Feb 2023 00:33:29 +0000
Message-ID: <216407.patch.1ebb2c4425b5@nixpkgs.nixlore.dev>
In-Reply-To: <216407@nixpkgs.nixlore.dev>
References: <216407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216407/commits/1ebb2c4425b5bb3e0a3bf0a5bc8ba7edcfc7a6d8
X-GitHub-Login: 9glenda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/tools/package-management/apx/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/package-management/apx/default.nix b/pkgs/tools/package-management/apx/default.nix
index ae6227747249..66772b80ebbb 100644
--- a/pkgs/tools/package-management/apx/default.nix
+++ b/pkgs/tools/package-management/apx/default.nix
@@ -26,7 +26,8 @@ buildGoModule rec {
     makeWrapper
     installShellFiles
   ];
-  patchPhase = ''
+
+  postPatch = ''
     sed -i "s#/etc/apx#$out/etc/apx#g" $(find . -name "*.go")
   '';
 
