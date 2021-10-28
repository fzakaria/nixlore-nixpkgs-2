From: "sheeaza" <winsdenny@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wrapFish: fix early variable expansion
Date: Thu, 28 Oct 2021 05:26:30 +0000
Message-ID: <143304.patch.30d581b29dea@nixpkgs.nixlore.dev>
In-Reply-To: <143304@nixpkgs.nixlore.dev>
References: <143304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143304/commits/30d581b29deabf668d793f3ee8b604895c4fcdf8
X-GitHub-Login: sheeaza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the bash script will retrieve the $var and cause the variable expand to empty
add \ to prevent this, and let fish command to retrieve the variable
---
 pkgs/shells/fish/wrapper.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/shells/fish/wrapper.nix b/pkgs/shells/fish/wrapper.nix
index 6713a69d560e..f978f2bdfa4d 100644
--- a/pkgs/shells/fish/wrapper.nix
+++ b/pkgs/shells/fish/wrapper.nix
@@ -20,6 +20,6 @@ in writeShellScriptBin "fish" ''
     set --prepend fish_complete_path ${escapeShellArgs complPath}
     set --prepend fish_function_path ${escapeShellArgs funcPath}
     set --local fish_conf_source_path ${escapeShellArgs confPath}
-    for c in $fish_conf_source_path/*; source $c; end
+    for c in \$fish_conf_source_path/*; source \$c; end
   " "$@"
 '')
