From: "Aleksandr Krivoshchekov" <SuperPaintmanDeveloper@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] 1password: fix postInstall phase for darwin
Date: Sat, 31 Oct 2020 20:16:06 +0000
Message-ID: <102268.patch.63b5f821d1c5@nixpkgs.nixlore.dev>
In-Reply-To: <102268@nixpkgs.nixlore.dev>
References: <102268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102268/commits/63b5f821d1c51112e1c35c7d48ab5f496f337036
X-GitHub-Login: SuperPaintman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/1password/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/1password/default.nix b/pkgs/applications/misc/1password/default.nix
index 3bab57a23d89..7123d8c903d3 100644
--- a/pkgs/applications/misc/1password/default.nix
+++ b/pkgs/applications/misc/1password/default.nix
@@ -33,8 +33,11 @@ stdenv.mkDerivation rec {
   '';
 
   postInstall = ''
-    installShellCompletion --bash --name op <($out/bin/op completion bash)
-    installShellCompletion --zsh --name _op <($out/bin/op completion zsh)
+    $out/bin/op completion bash > op.bash
+    $out/bin/op completion zsh > op.zsh
+
+    installShellCompletion --bash --name op ./op.bash
+    installShellCompletion --zsh --name _op ./op.zsh
   '';
 
   dontStrip = stdenv.isDarwin;
