From: "Otavio Salvador" <otavio@ossystems.com.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fzf: use full path of output in the scripts
Date: Tue, 18 Apr 2023 12:28:07 +0000
Message-ID: <226847.patch.2a1c3bfef288@nixpkgs.nixlore.dev>
In-Reply-To: <226847@nixpkgs.nixlore.dev>
References: <226847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226847/commits/2a1c3bfef288ee9f881ba48cbf06f78a2ee2b1db
X-GitHub-Login: otavio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Otavio Salvador <otavio@ossystems.com.br>
---
 pkgs/tools/misc/fzf/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/tools/misc/fzf/default.nix b/pkgs/tools/misc/fzf/default.nix
index 05cc36a40521..43b19d932836 100644
--- a/pkgs/tools/misc/fzf/default.nix
+++ b/pkgs/tools/misc/fzf/default.nix
@@ -82,6 +82,12 @@ buildGoModule rec {
     echo $out/share/fzf
     SCRIPT
     chmod +x $out/bin/fzf-share
+
+    # Use full path of output in the scripts.
+    substituteInPlace $out/share/fzf/completion.* $out/share/fzf/key-bindings.* \
+      --replace "\"fzf\"" "\"$out/bin/fzf\"" \
+      --replace "fzf-tmux " "$out/bin/fzf-tmux " \
+      --replace "fzf " "$out/bin/fzf "
   '';
 
   passthru.tests.version = testers.testVersion {
