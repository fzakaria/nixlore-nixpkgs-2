From: "Kenny Ballou" <kb@devnulllabs.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/57] elisp-packages: add perl5 and ncurses to buildInputs via overrideAttrs
Date: Fri, 13 Aug 2021 01:56:15 +0000
Message-ID: <133695.patch.a0849d4d3fa6@nixpkgs.nixlore.dev>
In-Reply-To: <133695@nixpkgs.nixlore.dev>
References: <133695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133695/commits/a0849d4d3fa6511f383c11d8032f416bce868d02
X-GitHub-Login: afrepues
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Erlang mode needs perl5 and ncurses to build, add buildInputs override.

Signed-off-by: Kenny Ballou <kb@devnulllabs.io>
(cherry picked from commit c06126fe26f39f0dc0a87875d531b24e39208639)
---
 .../editors/emacs/elisp-packages/melpa-packages.nix        | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix b/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix
index 9e7662fe4902..79290b5859ef 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix
+++ b/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix
@@ -116,6 +116,13 @@ let
           stripDebugList = [ "share" ];
         });
 
+        erlang = super.erlang.overrideAttrs (attrs: {
+          buildInputs = attrs.buildInputs ++ [
+            pkgs.perl
+            pkgs.ncurses
+          ];
+        });
+
         # https://github.com/syl20bnr/evil-escape/pull/86
         evil-escape = super.evil-escape.overrideAttrs (attrs: {
           postPatch = ''
