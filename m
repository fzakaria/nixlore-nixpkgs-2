From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vlang: skip unreadable Homebrew pkg-config files on darwin
Date: Sun, 13 Dec 2026 20:52:16 +0000
Message-ID: <602022.patch.169a75c76154@nixpkgs.nixlore.dev>
In-Reply-To: <602022@nixpkgs.nixlore.dev>
References: <602022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602022/commits/169a75c76154e31a4d8af086d2a7e67e7e28de4d
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vl/vlang/package.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/vl/vlang/package.nix b/pkgs/by-name/vl/vlang/package.nix
index deded5495626..0e4ed7a1a0ab 100644
--- a/pkgs/by-name/vl/vlang/package.nix
+++ b/pkgs/by-name/vl/vlang/package.nix
@@ -95,7 +95,13 @@ stdenv.mkDerivation {
     "local=1"
   ];
 
-  env.VC = vc;
+  env = {
+    VC = vc;
+  }
+  // lib.optionalAttrs stdenv.hostPlatform.isDarwin {
+    # V reads the unreadable Homebrew sqlite3.pc before the one in the store
+    PKG_CONFIG_PATH_DEFAULTS = "/var/empty";
+  };
 
   preBuild = ''
     export HOME=$(mktemp -d)
