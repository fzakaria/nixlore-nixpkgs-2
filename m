From: "ajs124" <git@ajs124.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] emacs.pkgs.evil-markdown: fix
Date: Fri, 17 Sep 2021 13:26:16 +0000
Message-ID: <138279.patch.df30b5d8ebfb@nixpkgs.nixlore.dev>
In-Reply-To: <138279@nixpkgs.nixlore.dev>
References: <138279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138279/commits/df30b5d8ebfb2e3909475c7081c78fc3fafcd038
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/emacs/elisp-packages/evil-markdown/default.nix     | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/evil-markdown/default.nix b/pkgs/applications/editors/emacs/elisp-packages/evil-markdown/default.nix
index 22f8ae64d9c0..58c542a57f4f 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/evil-markdown/default.nix
+++ b/pkgs/applications/editors/emacs/elisp-packages/evil-markdown/default.nix
@@ -2,7 +2,6 @@
 , trivialBuild
 , fetchFromGitHub
 , emacs
-, emacsPackages
 }:
 
 trivialBuild rec {
@@ -20,7 +19,7 @@ trivialBuild rec {
     emacs
   ] ++ propagatedUserEnvPkgs;
 
-  propagatedUserEnvPkgs = with emacsPackages; [
+  propagatedUserEnvPkgs = with emacs.pkgs; [
     evil
     markdown-mode
   ];
