From: "Stel Abrego" <stel@stel.codes>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] trashy: Generate and install man page
Date: Thu, 12 Oct 2023 22:25:45 +0000
Message-ID: <260782.patch.5cd96de1e4b3@nixpkgs.nixlore.dev>
In-Reply-To: <260782@nixpkgs.nixlore.dev>
References: <260782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260782/commits/5cd96de1e4b37114c6e1b4b783c1138be4cae87e
X-GitHub-Login: stelcodes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/trashy/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/misc/trashy/default.nix b/pkgs/tools/misc/trashy/default.nix
index cc985b8f3b35..a43c01655a6c 100644
--- a/pkgs/tools/misc/trashy/default.nix
+++ b/pkgs/tools/misc/trashy/default.nix
@@ -17,7 +17,10 @@ rustPlatform.buildRustPackage rec {
     installShellCompletion --cmd trash \
       --bash <($out/bin/trash completions bash) \
       --fish <($out/bin/trash completions fish) \
-      --zsh <($out/bin/trash completions zsh) \
+      --zsh <($out/bin/trash completions zsh)
+    $out/bin/trash manpage > trash.1
+    cp trash.1 trashy.1
+    installManPage trash.1 trashy.1
   '';
 
   meta = with lib; {
