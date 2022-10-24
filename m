From: "Weathercold" <weathercold.scr@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] top-level/all-packages: add vscode insiders pkgs
Date: Mon, 24 Oct 2022 15:48:51 +0000
Message-ID: <197584.patch.76e518043535@nixpkgs.nixlore.dev>
In-Reply-To: <197584@nixpkgs.nixlore.dev>
References: <197584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197584/commits/76e51804353504c5c29405ef91723e1f52c12b23
X-GitHub-Login: Weathercold
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d93a084ffcd1..abb48c045137 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -32561,10 +32561,13 @@ with pkgs;
   };
 
   vscode = callPackage ../applications/editors/vscode/vscode.nix { };
+  vscode-insiders = vscode.override { isInsiders = true; };
+
   vscode-fhs = vscode.fhs;
   vscode-fhsWithPackages = vscode.fhsWithPackages;
 
   vscode-with-extensions = callPackage ../applications/editors/vscode/with-extensions.nix { };
+  vscode-insiders-with-extensions = vscode-with-extensions.override { vscode = vscode-insiders; };
 
   vscode-utils = callPackage ../applications/editors/vscode/extensions/vscode-utils.nix { };
 
