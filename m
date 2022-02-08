From: "Kerstin Humm" <kerstin@erictapen.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/documentation: add placeholder option meta.buildDocsInSandbox for backwards compat
Date: Tue, 08 Feb 2022 16:11:58 +0000
Message-ID: <158642.patch.364d7403b861@nixpkgs.nixlore.dev>
In-Reply-To: <158642@nixpkgs.nixlore.dev>
References: <158642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158642/commits/364d7403b8612a423fa8630c5659d03d1fa095a9
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/misc/meta.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/nixos/modules/misc/meta.nix b/nixos/modules/misc/meta.nix
index 1410e33342a6..10b7fc6d95e4 100644
--- a/nixos/modules/misc/meta.nix
+++ b/nixos/modules/misc/meta.nix
@@ -54,6 +54,18 @@ in
         '';
       };
 
+      buildDocsInSandbox = mkOption {
+        type = types.bool // {
+          merge = loc: defs: defs;
+        };
+        internal = true;
+        default = false;
+        description = ''
+          This is an effectless placeholder, so modules from master don't fail to evaluate on systems based on nixos-21.11.
+          See <link xlink:href="https://github.com/NixOS/nixpkgs/pull/149532"/>
+        '';
+      };
+
     };
   };
 
