From: "Paul Grandperrin" <paul.grandperrin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] (vscode|vscodium)-fhs: fix missing desktop icon
Date: Tue, 01 Feb 2022 13:19:41 +0000
Message-ID: <157695.patch.5150255146bd@nixpkgs.nixlore.dev>
In-Reply-To: <157695@nixpkgs.nixlore.dev>
References: <157695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157695/commits/5150255146bd1abbad901a3b2881ab90a2130d1a
X-GitHub-Login: PaulGrandperrin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vscode/generic.nix | 7 ++-----
 1 file changed, 2 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/editors/vscode/generic.nix b/pkgs/applications/editors/vscode/generic.nix
index 72c753745168..45a86a73d029 100644
--- a/pkgs/applications/editors/vscode/generic.nix
+++ b/pkgs/applications/editors/vscode/generic.nix
@@ -161,12 +161,9 @@ let
       krb5
     ]) ++ additionalPkgs pkgs;
 
-    # restore desktop item icons
+    # symlink shared assets, including icons and desktop entries
     extraInstallCommands = ''
-      mkdir -p "$out/share/applications"
-      for item in ${unwrapped}/share/applications/*.desktop; do
-        ln -s "$item" "$out/share/applications/"
-      done
+      ln -s "${unwrapped}/share" "$out/"
     '';
 
     runScript = "${unwrapped}/bin/${executableName}";
