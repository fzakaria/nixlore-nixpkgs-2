From: "iosmanthus" <myosmanthustree@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] acquire user's home directory from /etc/passwd
Date: Tue, 11 May 2021 15:22:26 +0000
Message-ID: <122595.patch.e4f9160baab1@nixpkgs.nixlore.dev>
In-Reply-To: <122595@nixpkgs.nixlore.dev>
References: <122595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122595/commits/e4f9160baab1cd62301f0742f3dca0a63ee198dc
X-GitHub-Login: iosmanthus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: iosmanthus <myosmanthustree@gmail.com>
---
 pkgs/misc/vscode-extensions/remote-ssh/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/misc/vscode-extensions/remote-ssh/default.nix b/pkgs/misc/vscode-extensions/remote-ssh/default.nix
index 746bb4608ab8..20ec235f99b0 100644
--- a/pkgs/misc/vscode-extensions/remote-ssh/default.nix
+++ b/pkgs/misc/vscode-extensions/remote-ssh/default.nix
@@ -11,7 +11,7 @@ let
   # patch runs on remote machine hence use of which
   # links to local node if version is 12
   patch = ''
-    f="/home/''$USER/.vscode-server/bin/''$COMMIT_ID/node"
+    f="$(getent passwd $USER | cut -d: -f6)/.vscode-server/bin/$COMMIT_ID/node"
     localNodePath=''$(which node)
     if [ -x "''$localNodePath" ]; then
       localNodeVersion=''$(node -v)
