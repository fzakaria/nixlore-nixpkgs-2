From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos: Document system.build.toplevel
Date: Thu, 20 Jan 2022 14:13:10 +0000
Message-ID: <155883.patch.28e8aeb34dc2@nixpkgs.nixlore.dev>
In-Reply-To: <155883@nixpkgs.nixlore.dev>
References: <155883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155883/commits/28e8aeb34dc236db77405fbaeee99b29d6b3ec81
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/activation/top-level.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/nixos/modules/system/activation/top-level.nix b/nixos/modules/system/activation/top-level.nix
index e10d668ad2cf..eae4b8c4e65a 100644
--- a/nixos/modules/system/activation/top-level.nix
+++ b/nixos/modules/system/activation/top-level.nix
@@ -293,6 +293,16 @@ in
       '';
     };
 
+    system.build.toplevel = mkOption {
+      type = types.package;
+      readOnly = true;
+      description = ''
+        This option contains the store path that typically represents a NixOS system.
+
+        You can read this path in a custom deployment tool for example.
+      '';
+    };
+
   };
 
 
