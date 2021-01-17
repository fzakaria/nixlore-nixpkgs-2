From: "Sergey" <SeTSeR200018@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] telega: Fix pkg-config dependency
Date: Sun, 17 Jan 2021 13:27:18 +0000
Message-ID: <109630.patch.90febc0e345d@nixpkgs.nixlore.dev>
In-Reply-To: <109630@nixpkgs.nixlore.dev>
References: <109630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109630/commits/90febc0e345d854d1e5487ab6cc4430bc16444b9
X-GitHub-Login: SeTSeR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/applications/editors/emacs-modes/melpa-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/emacs-modes/melpa-packages.nix b/pkgs/applications/editors/emacs-modes/melpa-packages.nix
index 68869113b92a..7156bb86d617 100644
--- a/pkgs/applications/editors/emacs-modes/melpa-packages.nix
+++ b/pkgs/applications/editors/emacs-modes/melpa-packages.nix
@@ -341,7 +341,7 @@ let
         # Telega has a server portion for it's network protocol
         telega = super.telega.overrideAttrs (old: {
           buildInputs = old.buildInputs ++ [ pkgs.tdlib ];
-          nativeBuildInputs = [ external.pkgconfig ];
+          nativeBuildInputs = [ external.pkg-config ];
 
           postBuild = ''
             cd source/server
