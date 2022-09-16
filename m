From: "Noah Fontes" <noah@noahfontes.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nodePackages.btc-rpc-explorer: fix build
Date: Fri, 16 Sep 2022 06:50:24 +0000
Message-ID: <191451.patch.c695e0fc3942@nixpkgs.nixlore.dev>
In-Reply-To: <191451@nixpkgs.nixlore.dev>
References: <191451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191451/commits/c695e0fc394244413a9f4d9404aab9e9fefb66e3
X-GitHub-Login: impl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

btc-rpc-explorer refers to another package by its Git repository name,
btc-rpc-client, while that package calls itself bitcoin-core. This
discrepancy makes the dependency pinpointing logic unable to resolve the
package name correctly. Here we map the dependency's name to the name
expected by btc-rpc-explorer instead.
---
 pkgs/development/node-packages/overrides.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/development/node-packages/overrides.nix b/pkgs/development/node-packages/overrides.nix
index 0d231f60b0a9..1b57b1b638b4 100644
--- a/pkgs/development/node-packages/overrides.nix
+++ b/pkgs/development/node-packages/overrides.nix
@@ -101,6 +101,17 @@ final: prev: {
     '';
   };
 
+  btc-rpc-explorer = prev.btc-rpc-explorer.override (oldAttrs: {
+    # Package refers to this dependency as btc-rpc-client, but the dependency
+    # calls itself bitcoin-core, so we have to put it back to the expected name.
+    dependencies = map
+      (dep:
+        if dep.packageName == "bitcoin-core"
+        then dep // { packageName = "btc-rpc-client"; }
+        else dep)
+      oldAttrs.dependencies;
+  });
+
   carbon-now-cli = prev.carbon-now-cli.override {
     nativeBuildInputs = [ pkgs.buildPackages.makeWrapper ];
     prePatch = ''
