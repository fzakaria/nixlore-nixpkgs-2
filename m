From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] emacs generic.nix: append `-macport` to pname when appropriate
Date: Mon, 12 Jun 2023 13:32:33 +0000
Message-ID: <237354.patch.5cf0328c8a64@nixpkgs.nixlore.dev>
In-Reply-To: <237354@nixpkgs.nixlore.dev>
References: <237354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237354/commits/5cf0328c8a649421238b70bcbdafb9e526dae12c
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 441036d7f901a745e8436167dd4dcc9cebf88f54)
---
 pkgs/applications/editors/emacs/generic.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/editors/emacs/generic.nix b/pkgs/applications/editors/emacs/generic.nix
index 8f8a3665acb0..042ea3f05d95 100644
--- a/pkgs/applications/editors/emacs/generic.nix
+++ b/pkgs/applications/editors/emacs/generic.nix
@@ -140,6 +140,7 @@ mkDerivation (finalAttrs: (lib.optionalAttrs nativeComp {
 } // {
   pname = pname
           + (if noGui then "-nox"
+             else if (variant == "macport") then "-macport"
              else if withPgtk then "-pgtk"
              else if withGTK3 then "-gtk3"
              else if withGTK2 then "-gtk2"
