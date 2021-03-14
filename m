From: "Lily Ballard" <lily@sb.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] macvim: fix configuration
Date: Sun, 14 Mar 2021 08:33:49 +0000
Message-ID: <116293.patch.b0fde15bb2f0@nixpkgs.nixlore.dev>
In-Reply-To: <116293@nixpkgs.nixlore.dev>
References: <116293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116293/commits/b0fde15bb2f0880d17bb241a1491ae17d2131dc2
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

macvim.configure was broken in e03c068af5c because `buildEnv` doesn't take
`nativeBuildInputs`. Revert the change for `macvim`.
---
 pkgs/applications/editors/vim/macvim-configurable.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/vim/macvim-configurable.nix b/pkgs/applications/editors/vim/macvim-configurable.nix
index 7ed3dee9b6b9..6ea6b6c60940 100644
--- a/pkgs/applications/editors/vim/macvim-configurable.nix
+++ b/pkgs/applications/editors/vim/macvim-configurable.nix
@@ -29,7 +29,7 @@ let
           "/Applications/MacVim.app/Contents/MacOS"
           "/Applications/MacVim.app/Contents/bin"
         ];
-        nativeBuildInputs = [ makeWrapper ];
+        buildInputs = [ makeWrapper ];
         # We need to do surgery on the resulting app. We can't just make a wrapper for vim because this
         # is a GUI app. We need to copy the actual GUI executable image as AppKit uses the loaded image's
         # path to locate the bundle. We can use symlinks for other executables and resources though.
