From: "ckie" <git-525ff67@ckie.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] pkgs-lib: add libconfig format
Date: Mon, 02 Jan 2023 12:36:20 +0000
Message-ID: <208747.patch.97ccf6b70472@nixpkgs.nixlore.dev>
In-Reply-To: <208747@nixpkgs.nixlore.dev>
References: <208747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208747/commits/97ccf6b70472794a04755965e8cf14df154ad115
X-GitHub-Login: ckiee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/pkgs-lib/formats.nix | 18 ++++++++++++++++++
 1 file changed, 18 insertions(+)

diff --git a/pkgs/pkgs-lib/formats.nix b/pkgs/pkgs-lib/formats.nix
index 13aada3681f7..d143a9bda9ae 100644
--- a/pkgs/pkgs-lib/formats.nix
+++ b/pkgs/pkgs-lib/formats.nix
@@ -417,4 +417,22 @@ rec {
       '';
     };
 
+    libconfig = { }: {
+      type = with lib.types;
+        let
+          valueType = nullOr (oneOf [
+            bool
+            int
+            float
+            str
+            path
+            (attrsOf valueType)
+            (listOf valueType)
+          ]) // {
+            description = "Libconfig value";
+          };
+        in valueType;
+      generate = name: value:
+        pkgs.writeText name (lib.generators.toLibconfig { } value);
+    };
 }
