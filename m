From: "wzy" <32936898+Freed-Wu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] trash-cli: add shell completions
Date: Thu, 30 Mar 2023 08:36:17 +0000
Message-ID: <223887.patch.44e52447aa88@nixpkgs.nixlore.dev>
In-Reply-To: <223887@nixpkgs.nixlore.dev>
References: <223887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223887/commits/44e52447aa88dea308f801d21ca8006b1e9ecc6c
X-GitHub-Login: Freed-Wu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/trash-cli/default.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/tools/misc/trash-cli/default.nix b/pkgs/tools/misc/trash-cli/default.nix
index f607da9099a0..fdc99fcfaa00 100644
--- a/pkgs/tools/misc/trash-cli/default.nix
+++ b/pkgs/tools/misc/trash-cli/default.nix
@@ -43,6 +43,16 @@ python3Packages.buildPythonApplication rec {
 
     runHook postInstallCheck
   '';
+  postInstall = ''
+    for bin in trash{,-{empty,list,put,restore}}; do
+      $out/bin/$bin --print-completion bash > $bin
+      install -Dm644 $bin -t $out/share/bash-completion/completions
+      $out/bin/$bin --print-completion zsh > _$bin
+      install -Dm644 _$bin -t $out/share/zsh/site-functions
+      $out/bin/$bin --print-completion tcsh > $bin.csh
+      install -Dm644 $bin.csh -t $out/etc/profile.d
+    done
+  '';
 
   meta = with lib; {
     homepage = "https://github.com/andreafrancia/trash-cli";
