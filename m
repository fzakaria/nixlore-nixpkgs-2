From: "Mika Tammi" <mikatammi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] kvmtool: drop -Wno-error=discarded-qualifiers
Date: Fri, 30 Oct 2026 15:18:47 +0000
Message-ID: <581013.patch.7f835fee7003@nixpkgs.nixlore.dev>
In-Reply-To: <581013@nixpkgs.nixlore.dev>
References: <581013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581013/commits/7f835fee7003dcbbf3dc8ce8fe5c792579747bee
X-GitHub-Login: mikatammi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
Signed-off-by: Mika Tammi <mikatammi@gmail.com>
---
 pkgs/by-name/kv/kvmtool/package.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/by-name/kv/kvmtool/package.nix b/pkgs/by-name/kv/kvmtool/package.nix
index 58336d55a69e..31f156dfc505 100644
--- a/pkgs/by-name/kv/kvmtool/package.nix
+++ b/pkgs/by-name/kv/kvmtool/package.nix
@@ -21,9 +21,6 @@ stdenv.mkDerivation {
 
   buildInputs = lib.optionals withLibfdt [ dtc ];
 
-  # glibc 2.43 C23 const-preserving strchr/strstr macros
-  env.NIX_CFLAGS_COMPILE = "-Wno-error=discarded-qualifiers";
-
   enableParallelBuilding = true;
 
   makeFlags = [
