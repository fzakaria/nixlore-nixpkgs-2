From: "Artturin" <Artturin@artturin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] bash: fix substituting the shebang in bashbug
Date: Sat, 18 Dec 2021 18:53:04 +0000
Message-ID: <151227.patch.1f064c950da3@nixpkgs.nixlore.dev>
In-Reply-To: <151227@nixpkgs.nixlore.dev>
References: <151227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151227/commits/1f064c950da3b06103f19a66b42acca02c8b3361
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

currently bashInteractive has noninteractive bash in its dependencies
this fixes that
---
 pkgs/shells/bash/4.4.nix | 2 +-
 pkgs/shells/bash/5.1.nix | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/shells/bash/4.4.nix b/pkgs/shells/bash/4.4.nix
index 84cbba8eac4a..e525c19e305a 100644
--- a/pkgs/shells/bash/4.4.nix
+++ b/pkgs/shells/bash/4.4.nix
@@ -104,7 +104,7 @@ stdenv.mkDerivation rec {
   postFixup = if interactive
     then ''
       substituteInPlace "$out/bin/bashbug" \
-        --replace '${stdenv.shell}' "$out/bin/bash"
+        --replace '${stdenv.shellPackage}/bin/sh' "$out/bin/sh"
     ''
     # most space is taken by locale data
     else ''
diff --git a/pkgs/shells/bash/5.1.nix b/pkgs/shells/bash/5.1.nix
index efa90b0499eb..248b89cdc767 100644
--- a/pkgs/shells/bash/5.1.nix
+++ b/pkgs/shells/bash/5.1.nix
@@ -95,7 +95,7 @@ stdenv.mkDerivation rec {
     if interactive
     then ''
       substituteInPlace "$out/bin/bashbug" \
-        --replace '${stdenv.shell}' "$out/bin/bash"
+        --replace '${stdenv.shellPackage}/bin/sh' "$out/bin/sh"
     ''
     # most space is taken by locale data
     else ''
