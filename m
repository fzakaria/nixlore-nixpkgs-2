From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-fhs: remove no longer necessary workaround after #183874
Date: Sun, 19 Mar 2023 20:20:13 +0000
Message-ID: <222074.patch.3dd5dc0daa44@nixpkgs.nixlore.dev>
In-Reply-To: <222074@nixpkgs.nixlore.dev>
References: <222074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222074/commits/3dd5dc0daa44ad3eb99aba4fb40e5b4c42e98477
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vscode/generic.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/applications/editors/vscode/generic.nix b/pkgs/applications/editors/vscode/generic.nix
index c2036566b384..dc2aa6d40800 100644
--- a/pkgs/applications/editors/vscode/generic.nix
+++ b/pkgs/applications/editors/vscode/generic.nix
@@ -174,10 +174,6 @@ let
       krb5
     ]) ++ additionalPkgs pkgs;
 
-    extraBwrapArgs = [
-      "--bind-try /etc/nixos/ /etc/nixos/"
-    ];
-
     # symlink shared assets, including icons and desktop entries
     extraInstallCommands = ''
       ln -s "${unwrapped}/share" "$out/"
