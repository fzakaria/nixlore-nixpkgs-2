From: "Michael Pacheco" <git@michaelpacheco.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-extensions.vadimcn.vscode-lldb: Fix python script pathname error
Date: Wed, 05 Jul 2023 05:32:37 +0000
Message-ID: <241599.patch.a72e5d369800@nixpkgs.nixlore.dev>
In-Reply-To: <241599@nixpkgs.nixlore.dev>
References: <241599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241599/commits/a72e5d3698004c7f623871353f7c176f5b4f94c6
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There was a change in upstream (see vadimcn/codelldb@7a6346b5a6a6f14e436d7a32b1c45fd393c84489 ) which changes the location of the python scripts. Fixes nixos/nixpkgs#239403.

Signed-off-by: Michael Pacheco <git@michaelpacheco.org>
(cherry picked from commit ca7381d5e279d9439d9c02f081e82ef28f2058d7)
---
 .../editors/vscode/extensions/vadimcn.vscode-lldb/default.nix  | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/vscode/extensions/vadimcn.vscode-lldb/default.nix b/pkgs/applications/editors/vscode/extensions/vadimcn.vscode-lldb/default.nix
index 34da970f745d..c994e53f37ef 100644
--- a/pkgs/applications/editors/vscode/extensions/vadimcn.vscode-lldb/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/vadimcn.vscode-lldb/default.nix
@@ -106,7 +106,8 @@ in stdenv.mkDerivation {
 
     mkdir -p $ext/{adapter,formatters}
     mv -t $ext vsix-extracted/extension/*
-    cp -t $ext/adapter ${adapter}/{bin,lib}/* ../adapter/*.py
+    cp -t $ext/adapter ${adapter}/{bin,lib}/*
+    cp -r ../adapter/scripts $ext/adapter
     wrapProgram $ext/adapter/codelldb \
       --set-default LLDB_DEBUGSERVER_PATH "${lldb.out}/bin/lldb-server"
     cp -t $ext/formatters ../formatters/*.py
