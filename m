From: "Gabriel Fontes" <eu@misterio.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] flavours: install shell completions using process substitution
Date: Mon, 28 Jun 2021 21:20:07 +0000
Message-ID: <128558.patch.91bfe5b94866@nixpkgs.nixlore.dev>
In-Reply-To: <128558@nixpkgs.nixlore.dev>
References: <128558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128558/commits/91bfe5b94866890f718ee402358216737d617068
X-GitHub-Login: Misterio77
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/applications/misc/flavours/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/misc/flavours/default.nix b/pkgs/applications/misc/flavours/default.nix
index ae5a218f4707..4cebb357a6bc 100644
--- a/pkgs/applications/misc/flavours/default.nix
+++ b/pkgs/applications/misc/flavours/default.nix
@@ -19,10 +19,10 @@ rustPlatform.buildRustPackage rec {
   nativeBuildInputs = [ installShellFiles ];
 
   postInstall = ''
-    $out/bin/flavours --completions bash > flavours.bash
-    $out/bin/flavours --completions fish > flavours.fish
-    $out/bin/flavours --completions zsh > _flavours
-    installShellCompletion --zsh _flavours --fish flavours.fish --bash flavours.bash
+    installShellCompletion --cmd flavours \
+      --zsh <($out/bin/flavours --completions zsh) \
+      --fish <($out/bin/flavours --completions fish) \
+      --bash <($out/bin/flavours --completions bash)
   '';
 
   meta = with lib; {
