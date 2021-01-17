From: "Sergey Makarov" <setser200018@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] telega: Fix build
Date: Sun, 17 Jan 2021 13:27:17 +0000
Message-ID: <109630.patch.327e535e95f2@nixpkgs.nixlore.dev>
In-Reply-To: <109630@nixpkgs.nixlore.dev>
References: <109630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109630/commits/327e535e95f2235575fe7421b84b2b9a9924aa79
X-GitHub-Login: SeTSeR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/emacs-modes/melpa-packages.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/editors/emacs-modes/melpa-packages.nix b/pkgs/applications/editors/emacs-modes/melpa-packages.nix
index 93e215753c79..68869113b92a 100644
--- a/pkgs/applications/editors/emacs-modes/melpa-packages.nix
+++ b/pkgs/applications/editors/emacs-modes/melpa-packages.nix
@@ -341,6 +341,7 @@ let
         # Telega has a server portion for it's network protocol
         telega = super.telega.overrideAttrs (old: {
           buildInputs = old.buildInputs ++ [ pkgs.tdlib ];
+          nativeBuildInputs = [ external.pkgconfig ];
 
           postBuild = ''
             cd source/server
