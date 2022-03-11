From: "a-kenji" <aks.kenji@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fixup! remove reduntant $src attribute
Date: Fri, 11 Mar 2022 17:26:33 +0000
Message-ID: <163688.patch.78793e740c79@nixpkgs.nixlore.dev>
In-Reply-To: <163688@nixpkgs.nixlore.dev>
References: <163688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163688/commits/78793e740c79f19cdda2226133c84b6c32acb042
X-GitHub-Login: a-kenji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: zowoq <59103226+zowoq@users.noreply.github.com>
---
 pkgs/tools/misc/zellij/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/misc/zellij/default.nix b/pkgs/tools/misc/zellij/default.nix
index 69cf8e93413d..3463c5ccb6de 100644
--- a/pkgs/tools/misc/zellij/default.nix
+++ b/pkgs/tools/misc/zellij/default.nix
@@ -45,8 +45,8 @@ rustPlatform.buildRustPackage rec {
   '';
 
   postInstall = ''
-    mandown $src/docs/MANPAGE.md > ./zellij.1
-    installManPage ./zellij.1
+    mandown docs/MANPAGE.md > zellij.1
+    installManPage zellij.1
 
     installShellCompletion --cmd $pname \
       --bash <($out/bin/zellij setup --generate-completion bash) \
