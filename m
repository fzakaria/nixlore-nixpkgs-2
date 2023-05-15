From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] vscode: Fix missing executable permissions
Date: Mon, 15 May 2023 18:29:11 +0000
Message-ID: <232071.patch.32e2a0969b0e@nixpkgs.nixlore.dev>
In-Reply-To: <232071@nixpkgs.nixlore.dev>
References: <232071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232071/commits/32e2a0969b0ef2432d14c70531612ec996caf98c
X-GitHub-Login: jadewilk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The terminal does not open without this.

https://github.com/gentoo/gentoo/commit/4da5959
(cherry picked from commit 8d74a58c8d3c00d7917899c4d1d6dbc9f2e8a73d)
---
 pkgs/applications/editors/vscode/generic.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/applications/editors/vscode/generic.nix b/pkgs/applications/editors/vscode/generic.nix
index a87097547d32..bf44ba662a59 100644
--- a/pkgs/applications/editors/vscode/generic.nix
+++ b/pkgs/applications/editors/vscode/generic.nix
@@ -134,6 +134,9 @@ let
 
       # this fixes bundled ripgrep
       chmod +x resources/app/node_modules/@vscode/ripgrep/bin/rg
+
+      # see https://github.com/gentoo/gentoo/commit/4da5959
+      chmod +x resources/app/node_modules/node-pty/build/Release/spawn-helper
     '';
 
     inherit meta;
