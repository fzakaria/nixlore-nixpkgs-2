From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/tools/package-management/nix-template/default.nix
Date: Sun, 18 Jul 2021 20:19:35 +0000
Message-ID: <130580.patch.11abee4d8f3f@nixpkgs.nixlore.dev>
In-Reply-To: <130580@nixpkgs.nixlore.dev>
References: <130580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130580/commits/11abee4d8f3fdc39b9a46d44a2baf2f27e9f5ba5
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/package-management/nix-template/default.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/package-management/nix-template/default.nix b/pkgs/tools/package-management/nix-template/default.nix
index a4be55edce5b..13c254cbee29 100644
--- a/pkgs/tools/package-management/nix-template/default.nix
+++ b/pkgs/tools/package-management/nix-template/default.nix
@@ -35,9 +35,10 @@ rustPlatform.buildRustPackage rec {
     wrapProgram $out/bin/nix-template \
       --prefix PATH : ${lib.makeBinPath [ nix ]}
 
-    installShellCompletion --bash --cmd nix-template <($out/bin/nix-template completions bash)
-    installShellCompletion --zsh --cmd nix-template <($out/bin/nix-template completions zsh)
-    installShellCompletion --fish --cmd nix-template <($out/bin/nix-template completions fish)
+    installShellCompletion --cmd nix-template \
+      --bash <($out/bin/nix-template completions bash) \
+      --fish <($out/bin/nix-template completions fish) \
+      --zsh <($out/bin/nix-template completions zsh)
   '';
 
   meta = with lib; {
