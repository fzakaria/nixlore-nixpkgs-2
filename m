From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] nodePackages.ijavascript: init at 5.2.0
Date: Sat, 02 Jan 2021 16:56:00 +0000
Message-ID: <108235.patch.d4a9f0c84225@nixpkgs.nixlore.dev>
In-Reply-To: <108235@nixpkgs.nixlore.dev>
References: <108235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108235/commits/d4a9f0c84225e72aa1d718ad8a61bfb5a1e1612b
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/node-packages/default.nix        | 7 +++++++
 pkgs/development/node-packages/node-packages.json | 1 +
 2 files changed, 8 insertions(+)

diff --git a/pkgs/development/node-packages/default.nix b/pkgs/development/node-packages/default.nix
index 1ecb19b4cbfa..36ba75df33f8 100644
--- a/pkgs/development/node-packages/default.nix
+++ b/pkgs/development/node-packages/default.nix
@@ -77,6 +77,13 @@ let
       buildInputs = [ self.node-gyp-build pkgs.unbound ];
     };
 
+    ijavascript = super.ijavascript.override (oldAttrs: {
+      preRebuild = ''
+        export NPM_CONFIG_ZMQ_EXTERNAL=true
+      '';
+      buildInputs = oldAttrs.buildInputs ++ [ self.node-gyp-build pkgs.zeromq ];
+    });
+
     insect = super.insect.override (drv: {
       nativeBuildInputs = drv.nativeBuildInputs or [] ++ [ pkgs.psc-package self.pulp ];
     });
diff --git a/pkgs/development/node-packages/node-packages.json b/pkgs/development/node-packages/node-packages.json
index defb2703f098..4fa73b59e506 100644
--- a/pkgs/development/node-packages/node-packages.json
+++ b/pkgs/development/node-packages/node-packages.json
@@ -107,6 +107,7 @@
 , "hs-airdrop"
 , "hs-client"
 , "hueadm"
+, "ijavascript"
 , "inliner"
 , "imapnotify"
 , "indium"
