From: "oxalica" <oxalicc@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] vscode-extensions.vadimcn.vscode-lldb: x86_64-linux only
Date: Tue, 20 Oct 2020 14:08:02 +0000
Message-ID: <101179.patch.2cc65ccf6df6@nixpkgs.nixlore.dev>
In-Reply-To: <101179@nixpkgs.nixlore.dev>
References: <101179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101179/commits/2cc65ccf6df69949ff9c83d209dde4f95ebb8fca
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/vscode-extensions/vscode-lldb/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/misc/vscode-extensions/vscode-lldb/default.nix b/pkgs/misc/vscode-extensions/vscode-lldb/default.nix
index 2b2da76fbad7..6a10d54e2d66 100644
--- a/pkgs/misc/vscode-extensions/vscode-lldb/default.nix
+++ b/pkgs/misc/vscode-extensions/vscode-lldb/default.nix
@@ -95,6 +95,7 @@ in stdenv.mkDerivation rec {
     homepage = "https://github.com/vadimcn/vscode-lldb";
     license = with licenses; [ mit ];
     maintainers = with maintainers; [ oxalica ];
-    platforms = platforms.all;
+    # Build failed on x86_64-darwin.
+    platforms = [ "x86_64-linux" ];
   };
 }
