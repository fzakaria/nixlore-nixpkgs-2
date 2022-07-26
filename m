From: "Maria" <tuy_mearly@aleeas.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] balanceofsatoshis: add shell completion
Date: Tue, 26 Jul 2022 12:15:11 +0000
Message-ID: <182965.patch.8c10a967f748@nixpkgs.nixlore.dev>
In-Reply-To: <182965@nixpkgs.nixlore.dev>
References: <182965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182965/commits/8c10a967f748196308987d8fa041cd1a1e918e07
X-GitHub-Login: mariaa144
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/node-packages/overrides.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/development/node-packages/overrides.nix b/pkgs/development/node-packages/overrides.nix
index 9d3f74bae7e5..72200cdcc777 100644
--- a/pkgs/development/node-packages/overrides.nix
+++ b/pkgs/development/node-packages/overrides.nix
@@ -85,6 +85,16 @@ final: prev: {
     meta = oldAttrs.meta // { platforms = lib.platforms.linux; };
   });
 
+  balanceofsatoshis = prev.balanceofsatoshis.override {
+    nativeBuildInputs = [ pkgs.installShellFiles ];
+    postInstall = ''
+      installShellCompletion --cmd bos\
+        --bash <($out/bin/bos completion bash)\
+        --zsh <($out/bin/bos completion zsh)\
+        --fish <($out/bin/bos completion fish)
+    '';
+  };
+
   bitwarden-cli = prev."@bitwarden/cli".override {
     name = "bitwarden-cli";
   };
